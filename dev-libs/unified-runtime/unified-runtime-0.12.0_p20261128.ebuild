# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

EGIT_COMMIT="8f04e02b3b72d3f804af5fc45667a553ad8dc8a6"

DESCRIPTION="Unified Runtime"
HOMEPAGE="https://oneapi-src.github.io/unified-runtime/"
SRC_URI="
	https://github.com/oneapi-src/unified-runtime/archive/${EGIT_COMMIT}.tar.gz -> ${P}.gh.tar.gz
"

S="${WORKDIR}"/${PN}-${EGIT_COMMIT}

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="cuda l0 opencl rocm"

DEPEND="
	dev-libs/intel-compute-runtime
	>=dev-libs/unified-memory-framework-1.3.0
	cuda? ( dev-util/nvidia-cuda-toolkit )
	l0? ( dev-libs/level-zero:= )
	opencl? ( virtual/opencl )
	rocm? ( dev-util/rocm-smi:= )
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DUR_BUILD_EXAMPLES=OFF
		-DUR_BUILD_TESTS=OFF
		-DUR_BUILD_TOOLS=ON
		-DUR_BUILD_ADAPTER_L0=$(usex l0)
		-DUR_BUILD_ADAPTER_L0_V2=$(usex l0)
		# static L0 adapters force a fully static (bundled) UMF+hwloc build;
		# use the system umf with shared adapters instead
		-DUR_STATIC_ADAPTER_L0=OFF
		-DUR_STATIC_ADAPTER_L0_V2=OFF
		# cmake/FetchLevelZero.cmake only accepts a preinstalled loader when
		# pkg-config reports level-zero >= 1.36.0, otherwise it FetchContents a
		# copy of the loader into the build tree. This tree pins level-zero
		# < 1.33.1 (intel-compute-runtime requires it) and the L0 adapters build
		# fine against those headers, so pre-seed the variables the fetch branch
		# tests and keep using the system loader.
		$(usex l0 "-DLEVEL_ZERO_LIBRARY=${EPREFIX}/usr/$(get_libdir)/libze_loader.so" "")
		$(usex l0 "-DLEVEL_ZERO_INCLUDE_DIR=${EPREFIX}/usr/include/level_zero" "")
		$(usex l0 "-DLEVEL_ZERO_EXTRA_INCLUDE_DIRS=${EPREFIX}/usr/include" "")
		#-DUR_COMPUTE_RUNTIME_FETCH_REPO=OFF
		#-DUR_COMPUTE_RUNTIME_DIR="/usr/include"
		-DUR_BUILD_ADAPTER_OPENCL=$(usex opencl)
		-DUR_BUILD_ADAPTER_CUDA=$(usex cuda)
		-DUR_BUILD_ADAPTER_HIP=$(usex rocm)
		-DUR_BUILD_ADAPTER_NATIVE_CPU=ON
		-DUR_FORMAT_CPP_STYLE=OFF
		-DUR_USE_EXTERNAL_UMF=ON
		# UR's "find_package(umf 1.3.0 QUIET)" does not find the installed
		# package during the build (umf_DIR ends up NOTFOUND) and the build
		# silently falls back to FetchContent-cloning unified-memory-framework
		# into the build tree. Point CMake at the installed config explicitly.
		-Dumf_DIR="${EPREFIX}"/usr/$(get_libdir)/cmake/umf
	)
	cmake_src_configure
}
