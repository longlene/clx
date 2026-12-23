# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="06013e643f84b02ed73b3b01a21ff26dfb3aa224"

inherit cuda cmake toolchain-funcs

DESCRIPTION="C++/CUDA inference engine for explicitly registered Qwen checkpoints"
HOMEPAGE="https://github.com/Neroued/ninfer"
SRC_URI="https://github.com/Neroued/ninfer/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/ninfer-${COMMIT}"

# Apache-2.0: ninfer itself, plus xgrammar and its vendored dlpack. MIT: bundled
# third_party/{utf8proc,nlohmann,cpp-httplib,spdlog,llama-jinja,tomlplusplus},
# compiled directly into the binaries. unicode: Unicode case mapping data baked
# into llama-jinja's static library. BSD-2: xgrammar's picojson.
LICENSE="Apache-2.0 BSD-2 MIT unicode"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream hardcodes the CUDA architecture per NINFER_TARGET (rtx5090: sm_120a on
# x86-64, dgx_spark: sm_121a on aarch64) and refuses to configure with any other
# value. libjpeg comes from media-libs/libjpeg-turbo directly: the ::gentoo
# profile deprecates virtual/jpeg because that is its only remaining provider.
RDEPEND="
	dev-util/nvidia-cuda-toolkit:=
	media-video/ffmpeg:=
	media-libs/libjpeg-turbo:=
	>=net-misc/curl-7.85
	>=sys-apps/hwloc-2.5
	>=sys-libs/liburing-2.5
"
DEPEND="${RDEPEND}"
BDEPEND="
	>=dev-build/cmake-3.28
	dev-build/ninja
	virtual/pkgconfig
"

PATCHES=( "${FILESDIR}/${P}-install-rpath.patch" )

src_configure() {
	tc-export CXX CC

	cuda_add_sandbox

	# The build target also picks the CUDA arch and checks the host processor, so
	# it has to follow the arch the package is keyworded for.
	local ninfer_target=rtx5090
	[[ ${ARCH} == arm64 ]] && ninfer_target=dgx_spark

	local mycmakeargs=(
		-DCMAKE_CUDA_HOST_COMPILER="$(cuda_gccdir)"
		-DNINFER_TARGET=${ninfer_target}
		# off by default; NCCL multi-GPU path, no USE flag for it yet
		-DNINFER_ENABLE_DISTRIBUTED=OFF
	)
	cmake_src_configure
}

src_install() {
	# The patch adds install rules: binaries and the internal shared libraries
	# they link against (patched RUNPATH -> /usr/lib64).
	cmake_src_install
}
