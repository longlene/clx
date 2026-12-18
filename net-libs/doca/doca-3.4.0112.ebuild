# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

# NVIDIA numbers the DOCA release (3.4.0) and the SDK packages inside it
# (3.4.0112) separately; PV follows the packages because that is what the
# libraries, the pkg-config files and the SONAMEs carry.
DOCA_RELEASE="3.4.0"
DEB_REV="${PV}-1"

DESCRIPTION="DOCA SDK libraries and headers for accelerator-initiated RoCE verbs"
HOMEPAGE="https://developer.nvidia.com/doca"
DEB_BASE="https://linux.mellanox.com/public/repo/doca/${DOCA_RELEASE}/ubuntu24.04"
SRC_URI="
	amd64? (
		${DEB_BASE}/x86_64/pool/doca-sdk-common_${DEB_REV}_amd64.deb
		${DEB_BASE}/x86_64/pool/libdoca-sdk-common-dev_${DEB_REV}_amd64.deb
		${DEB_BASE}/x86_64/pool/doca-sdk-verbs_${DEB_REV}_amd64.deb
		${DEB_BASE}/x86_64/pool/libdoca-sdk-verbs-dev_${DEB_REV}_amd64.deb
		${DEB_BASE}/x86_64/pool/doca-sdk-gpunetio_${DEB_REV}_amd64.deb
		${DEB_BASE}/x86_64/pool/libdoca-sdk-gpunetio-dev_${DEB_REV}_amd64.deb
	)
	arm64? (
		${DEB_BASE}/aarch64/doca-sdk-common_${DEB_REV}_arm64.deb
		${DEB_BASE}/aarch64/libdoca-sdk-common-dev_${DEB_REV}_arm64.deb
		${DEB_BASE}/aarch64/doca-sdk-verbs_${DEB_REV}_arm64.deb
		${DEB_BASE}/aarch64/libdoca-sdk-verbs-dev_${DEB_REV}_arm64.deb
		${DEB_BASE}/aarch64/doca-sdk-gpunetio_${DEB_REV}_arm64.deb
		${DEB_BASE}/aarch64/libdoca-sdk-gpunetio-dev_${DEB_REV}_arm64.deb
	)
"
S="${WORKDIR}"

LICENSE="NVIDIA-DOCA"
SLOT="0/${DOCA_RELEASE}"
KEYWORDS="-* ~amd64 ~arm64"
IUSE="+gpunetio"
RESTRICT="bindist strip"

# Nothing is compiled here, so there is no DEPEND.  The GPUNetIO packages are
# fetched unconditionally (a few hundred KiB) to keep the Manifest
# USE-independent; the flag only decides whether they get installed, because
# they are the only part that needs libcuda.so.1, which x11-drivers/nvidia-drivers
# provides — a glibc-only package, so the dep is spelled for glibc profiles
# only rather than leaving the vendor binaries unsatisfiable on musl.
RDEPEND="
	>=sys-cluster/rdma-core-63
	dev-libs/libnl:=
	gpunetio? ( elibc_glibc? ( x11-drivers/nvidia-drivers:= ) )
"

# The vendor prefix the SDK and its examples are documented against; the
# DOCA pkg-config files and the tools/doca_lib_dir marker expect it verbatim.
DOCADIR="/opt/mellanox/doca"

QA_PREBUILT="${DOCADIR#/}/*"

src_install() {
	local triplet
	case ${ARCH} in
		amd64) triplet=x86_64-linux-gnu ;;
		arm64) triplet=aarch64-linux-gnu ;;
		*) die "unsupported ARCH: ${ARCH}" ;;
	esac

	# The data.tar of every package holds a slice of the same vendor tree, so
	# the unpacked workdir is already the install tree.  cp -a keeps the
	# libdoca_*.so development symlinks that doins would flatten.
	dodir "${DOCADIR}"
	cp -a "${WORKDIR}${DOCADIR}/." "${ED}${DOCADIR}/" || die

	if ! use gpunetio; then
		rm -f "${ED}${DOCADIR}"/lib/${triplet}/libdoca_gpunetio* || die
		rm -f "${ED}${DOCADIR}"/lib/${triplet}/pkgconfig/doca-gpunetio*.pc || die
		rm -f "${ED}${DOCADIR}"/include/doca_gpunetio* || die
	fi

	# Upstream instead drops files into /etc/ld.so.conf.d and /etc/profile.d.
	local conf="${T}/99doca"
	cat <<-EOF > "${conf}" || die
		PKG_CONFIG_PATH=${EPREFIX}${DOCADIR}/lib/${triplet}/pkgconfig
		LDPATH=${EPREFIX}${DOCADIR}/lib/${triplet}
	EOF
	newenvd "${conf}" 99doca

	# Prebuilt libraries: revdep-rebuild must not chase their undefined
	# GPU and mlx5 symbols.
	insinto /etc/revdep-rebuild
	newins - 80${PN} <<-EOF
		SEARCH_DIRS_MASK="${EPREFIX}${DOCADIR}"
	EOF

	einstalldocs
	newdoc "${WORKDIR}/usr/share/doc/doca-sdk-common/copyright" LICENSE
}
