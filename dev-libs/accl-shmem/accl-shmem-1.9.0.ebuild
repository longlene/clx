# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="shmem"
MY_P="${MY_PN}-${PV}"

inherit cmake

DESCRIPTION="ACLSHMEM shared-memory layer for Ascend device-side communication"
HOMEPAGE="https://github.com/hicann/shmem"
SRC_URI="https://github.com/hicann/shmem/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="CANN-Open-Software-License-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+ascend950"

# Bisheng from the CANN toolkit compiles the device kernels; nlohmann-json
# replaces the tree scripts/build.sh clones into 3rdparty/json for the 950
# backend.  The library dlopens the ACL runtime, hcomm and the RDMA agent at
# run time, so those come from the toolkit rather than being linked.
BDEPEND="
	dev-libs/ascend-cann
	>=dev-cpp/nlohmann_json-3.11
"
DEPEND="
	${BDEPEND}
"
RDEPEND="
	dev-libs/ascend-cann
"

# Upstream installs into <prefix>/{bin,include,lib,src}; the vendor binary
# package uses the same layout under /usr/local/Ascend/shmem, and consumers
# pass it as SHMEM_SRC and SHMEM_PREFIX.
SHMEMDIR="/opt/Ascend/shmem"

# The toolkit records its path in an env.d file, which the build environment
# does not read, so take it from the installed slot instead of hardcoding it.
ascend-cann_home() {
	local pf
	pf=$(best_version dev-libs/ascend-cann)
	pf=${pf##*/}
	printf '%s' "/opt/Ascend/cann/${pf##*-cann-}"
}

src_prepare() {
	cmake_src_prepare

	# Ascend950 sources include <nlohmann/json.hpp> through the 3rdparty path
	# the vendor build script populates with a git clone.
	mkdir -p "${S}/3rdparty/json/single_include" || die
	ln -s "${ESYSROOT}/usr/include/nlohmann" \
		"${S}/3rdparty/json/single_include/nlohmann" || die
}

src_configure() {
	local cann
	cann="$(ascend-cann_home)"
	export ASCEND_HOME_PATH="${cann}"
	export ASCEND_TOOLKIT_HOME="${cann}"
	export PATH="${cann}/bin:${cann}/tools/ccec_compiler/bin:${PATH}"
	export LD_LIBRARY_PATH="${cann}/lib64:${cann}/devlib:${LD_LIBRARY_PATH}"

	# Unit tests, examples, MPI bootstrapping and the Python wheel stay out of
	# the build: they need an NPU (or pybind11 and torch-npu) to be of any use.
	local mycmakeargs=(
		-DSOC_TYPE="$(usex ascend950 Ascend950 '')"
		-DUSE_UNIT_TEST=OFF
		-DUSE_EXAMPLES=OFF
		-DBUILD_PYTHON=OFF
		-DACLSHMEM_RDMA_SUPPORT=OFF
	)
	cmake_src_configure
}

src_install() {
	# CMakeLists.txt pins CMAKE_INSTALL_PREFIX to a source-relative path, so
	# the eclass installs under /usr and the tree is moved afterwards.
	cmake_src_install

	local d="${ED}${SHMEMDIR}"
	mkdir -p "${d}" || die
	local sub
	for sub in bin include lib src; do
		[[ -e ${ED}/usr/${sub} ]] || continue
		mv "${ED}/usr/${sub}" "${d}/" || die "moving ${sub} into ${SHMEMDIR}"
	done

	local conf="${T}/99accl-shmem"
	cat <<-EOF > "${conf}" || die
		LDPATH=${EPREFIX}${SHMEMDIR}/lib
		SHMEM_HOME_PATH=${EPREFIX}${SHMEMDIR}
	EOF
	newenvd "${conf}" 99accl-shmem

	einstalldocs
	dodoc LICENSE
}
