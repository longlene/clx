# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="Infernix"
MY_PV="windows-${PV}"

inherit cuda cmake toolchain-funcs

DESCRIPTION="C++/CUDA single-GPU inference engine for Qwen3.8 on the RTX 5090"
HOMEPAGE="https://github.com/Wallawalla47/Infernix"
SRC_URI="https://github.com/Wallawalla47/${MY_PN}/archive/refs/tags/${MY_PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${MY_PV}"

# Apache-2.0: infernix itself, plus the vendored xgrammar and its dlpack.
# MIT: the bundled third_party/{cpp-httplib,llama-jinja,nlohmann,spdlog,
# tomlplusplus,utf8proc}, compiled straight into the binaries. unicode: the
# Unicode character data shipped with utf8proc and llama-jinja. BSD-2:
# xgrammar's picojson.
LICENSE="Apache-2.0 BSD-2 MIT unicode"
SLOT="0"
KEYWORDS="~amd64"

# Upstream compiles the kernels for sm_120a only (consumer Blackwell) and stops
# with an error on any other architecture, so this runs on an RTX 5090 and
# nothing older; the CUDA architecture is not a knob to expose.
RDEPEND="
	dev-util/nvidia-cuda-toolkit:=
	media-video/ffmpeg:=
	media-libs/libjpeg-turbo:=
	>=net-misc/curl-7.85
"
DEPEND="${RDEPEND}"
BDEPEND="
	>=dev-build/cmake-3.28
	dev-build/ninja
	virtual/pkgconfig
"

# src/media/pdf links against PDFium from a prebuilt pdfium-binaries tree named
# by PDFIUM_ROOT; that tree has no Gentoo package, so PDF documents are refused.
# Without it the build and everything else works (configure says so).

PATCHES=(
	"${FILESDIR}/${P}-build-id-env.patch"
)

src_configure() {
	tc-export CC CXX

	cuda_add_sandbox

	local mycmakeargs=(
		-DCMAKE_CUDA_ARCHITECTURES=120a
		-DCMAKE_CUDA_HOST_COMPILER="$(cuda_gccdir)"
		-DINFERNIX_BUILD_APPS=ON
		-DBUILD_TESTING=OFF
		-DINFERNIX_BUILD_BENCHMARKS=OFF
		-DINFERNIX_CUDA_LINEINFO=OFF
		-DINFERNIX_PDL_SKEW=OFF
	)
	cmake_src_configure
}

src_compile() {
	# cmake/GenerateBuildId.cmake stamps the build id into the binaries at build
	# time from `git describe`; a release tarball has no .git, so it would fall
	# back to "build unknown" and warn. Say what was built instead (the upstream
	# check of this variable needs the build-id-env patch to take any effect).
	export INFERNIX_BUILD_ID="${P}"
	cmake_src_compile
}

src_install() {
	# The project has no install() rules: it ships the built binaries itself.
	dobin "${BUILD_DIR}"/apps/{infernix,infernix-serve,infernix-launcher,infernix-perplexity,infernix-certify}

	dodoc README.md LICENSE infernix.example.toml
	einstalldocs
}
