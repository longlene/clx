# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit check-reqs

# CANN ships one Makeself per architecture whose payload holds one nested
# Makeself per component (bisheng, hcomm, npu-runtime, ...).  The components
# are merged into one tree, which is what the vendor installer produces as
# well; the symlink farm on top of it is copied from the component payloads'
# own *_custom_create_softlink.sh scripts.
CANN_BASE="https://ascend.devcloud.huaweicloud.com/artifactory/cann-run/software"
MY_PN="Ascend-cann-toolkit"

DESCRIPTION="CANN toolkit: Bisheng compiler, ACL runtime and Ascend C headers"
HOMEPAGE="https://www.hiascend.com/en/developer/cann"
SRC_URI="
	arm64? ( ${CANN_BASE}/${PV}/aarch64/${MY_PN}_${PV}_linux-aarch64.run )
	amd64? ( ${CANN_BASE}/${PV}/x86_64/${MY_PN}_${PV}_linux-x86_64.run )
"
S="${WORKDIR}"

LICENSE="CANN-Open-Software-License-2.0"
SLOT="0/${PV}"
KEYWORDS="-* ~amd64 ~arm64"
IUSE="aoe ide simulator tools"
RESTRICT="bindist strip"

# The Bisheng cross sysroot carries its own libcrypt; libz comes from the
# system and is linked by the vendored compiler binaries.
RDEPEND="
	>=virtual/libcrypt-2:=
	virtual/zlib:=
"
BDEPEND="net-misc/rsync"

# The merged tree plus one component payload extracted at a time.
CHECKREQS_DISK_BUILD="8G"

# Vendor layout: consumers pass this as ASCEND_HOME_PATH, and set_env.sh,
# the ACL headers and the Bisheng driver all expect it verbatim.
CANNPREFIX="/opt/Ascend/cann/${PV}"

QA_PREBUILT="${CANNPREFIX#/}/*"
# The components resolve each other through LD_LIBRARY_PATH and dlopen, so the
# DT_NEEDED entries pointing at libraries in a sibling directory are expected.
QA_DT_NEEDED="${CANNPREFIX#/}/*"

# Components that make up the compiler, the runtime and the Ascend C headers.
CANN_CORE="
	cann-npu-runtime
	cann-acl-extend
	cann-asc-devkit
	cann-metadef
	cann-opbase
	cann-hcomm
	cann-bisheng-compiler
	cann-asc-tools
	cann-pto-isa
	cann-pto-as
	cann-tbe-tik
	cann-ge-executor
	cann-ge-compiler
	cann-graph-autofusion
	cann-dflow-executor
	cann-ncs
	cann-pypto
	pyACL
	ascendnpu-ir
	test-ops
"

ascend-cann_enabled() {
	local name=$1 c
	for c in ${CANN_CORE}; do
		[[ ${c} == "${name}" ]] && return 0
	done
	case ${name} in
		cann-simulator) use simulator ;;
		cann-aoe) use aoe ;;
		cann-oam-tools) use tools ;;
		mindstudio-*|ascend-mindstudio-*) use ide ;;
		*) die "ascend-cann: unclassified component ${name}" ;;
	esac
}

src_unpack() {
	local arch=aarch64
	use amd64 && arch=x86_64

	# makeself refuses an existing --extract target, so nothing is pre-created;
	# HOME keeps the installer's own log files out of the tree.
	mkdir -p "${WORKDIR}/toolkit" || die
	HOME="${T}" bash "${DISTDIR}/${MY_PN}_${PV}_linux-${arch}.run" \
		--extract="${WORKDIR}/toolkit/payload" --noexec ||
		die "extracting ${MY_PN}_${PV}_linux-${arch}.run"

	mkdir -p "${WORKDIR}/cann" || die

	local pkg name dir short
	for pkg in "${WORKDIR}"/toolkit/payload/run_package/*.run; do
		name=$(basename "${pkg}" .run)
		# strip the version suffix: cann-hcomm_9.2.2_linux-aarch64 -> cann-hcomm
		short=${name%%_*}
		ascend-cann_enabled "${short}" || { einfo "skipping component ${name}"; continue; }

		dir="${WORKDIR}/component"
		rm -rf "${dir}"
		HOME="${T}" bash "${pkg}" --extract="${dir}" --noexec > /dev/null ||
			die "extracting component ${name}"
		# Later components in the vendor order win, as they do during an
		# upstream install.  rsync because components collide on mode 0444
		# files (set_env.sh) and on paths one of them ships as a symlink and
		# another as a directory, neither of which cp or tar can replace.
		rsync -a --force "${dir}/" "${WORKDIR}/cann/" || die "merging ${name}"
		rm -rf "${dir}"
		einfo "merged component ${name}"
	done
}

src_install() {
	local archdir=aarch64-linux
	use amd64 && archdir=x86_64-linux

	dodir "${CANNPREFIX}"
	rsync -a --force "${WORKDIR}/cann/" "${ED}${CANNPREFIX}/" || die

	local a="${ED}${CANNPREFIX}"
	local d f

	# The payloads carry their files under <arch>-linux/; the vendor installer
	# exposes the usual ASCEND_HOME_PATH names on top of it.
	for d in bin include devlib pkg_inc asc ascendc tikcpp python runtime; do
		[[ -e ${a}/${d} || ! -e ${a}/${archdir}/${d} ]] && continue
		dosym "${archdir}/${d}" "${CANNPREFIX}/${d}"
	done

	# lib64 is the exception: some components ship kernel objects directly in
	# it, so the shared libraries are linked in next to them rather than
	# replacing the directory.
	if [[ -d ${a}/${archdir}/lib64 ]]; then
		mkdir -p "${a}/lib64" || die
		local n
		for f in "${a}/${archdir}/lib64"/*; do
			[[ -e ${f} || -L ${f} ]] || continue
			n=${f##*/}
			[[ -e ${a}/lib64/${n} || -L ${a}/lib64/${n} ]] && continue
			ln -sfn "../${archdir}/lib64/${n}" "${a}/lib64/${n}" || die
		done
	fi
	[[ ${archdir} == aarch64-linux ]] && dosym aarch64-linux "${CANNPREFIX}/arm64-linux"

	# Ascend C sources are compiled through compiler/tikcpp/tikcfw.
	if [[ -d ${a}/${archdir}/tikcpp ]]; then
		dodir "${CANNPREFIX}/compiler"
		dosym "../${archdir}/tikcpp" "${CANNPREFIX}/compiler/tikcpp"
	fi

	# set_env.sh puts Bisheng on PATH through tools/ccec_compiler, and the
	# toolchain expects toolkit/toolchain/hcc.
	if [[ -d ${a}/tools/bisheng_compiler ]]; then
		dosym bisheng_compiler "${CANNPREFIX}/tools/ccec_compiler"
		dodir "${CANNPREFIX}/toolkit/toolchain"
		[[ -d ${a}/tools/hcc ]] && dosym ../../tools/hcc "${CANNPREFIX}/toolkit/toolchain/hcc"

		# ASCEND_HOME_PATH/bin is what callers such as mflashkv invoke.
		local bindir=${a}/${archdir}/bin
		mkdir -p "${bindir}" || die
		for f in "${a}"/tools/bisheng_compiler/bin/*; do
			[[ -f ${f} ]] || continue
			ln -sfn "../../tools/bisheng_compiler/bin/$(basename "${f}")" \
				"${bindir}/$(basename "${f}")" || die
		done
		for f in "${a}"/tools/bisheng_compiler/include/*.h; do
			[[ -f ${f} ]] || continue
			dosym "../../tools/bisheng_compiler/include/$(basename "${f}")" \
				"${CANNPREFIX}/include/$(basename "${f}")"
		done
		for f in "${a}"/tools/bisheng_compiler/lib/*.so; do
			[[ -f ${f} ]] || continue
			dosym "../../tools/bisheng_compiler/lib/$(basename "${f}")" \
				"${CANNPREFIX}/lib64/$(basename "${f}")"
		done
	fi

	# Symlinks the vendor installer leaves dangling when a component (or the
	# driver) is not installed cannot be resolved at build time.
	local dangling="${T}/dangling-symlinks"
	find "${ED}${CANNPREFIX}" -xtype l -print -delete > "${dangling}" || die
	if [[ -s ${dangling} ]]; then
		einfo "dropped $(wc -l < "${dangling}") dangling symlinks (they point at the"
		einfo "Ascend driver or at a component disabled by USE)"
		newdoc "${dangling}" dropped-symlinks.txt
	fi

	local conf="${T}/99ascend-cann"
	cat <<-EOF > "${conf}" || die
		ASCEND_HOME_PATH=${EPREFIX}${CANNPREFIX}
		PATH=${EPREFIX}${CANNPREFIX}/bin:${EPREFIX}${CANNPREFIX}/tools/ccec_compiler/bin:${EPREFIX}${CANNPREFIX}/tools/profiler/bin
		LDPATH=${EPREFIX}${CANNPREFIX}/lib64:${EPREFIX}${CANNPREFIX}/lib64/plugin/opskernel:${EPREFIX}${CANNPREFIX}/lib64/plugin/nnengine:${EPREFIX}${CANNPREFIX}/devlib
		PYTHONPATH=${EPREFIX}${CANNPREFIX}/python/site-packages
	EOF
	newenvd "${conf}" 99ascend-cann

	insinto /etc/revdep-rebuild
	newins - 80${PN} <<-EOF
		SEARCH_DIRS_MASK="${EPREFIX}${CANNPREFIX}"
	EOF

	einstalldocs
	newdoc "${WORKDIR}/toolkit/payload/script/eula_en.txt" LICENSE
}
