# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_COMMIT="f7e9ad57e01b2fb6a3f55785d683e09a19cc0153"
MY_GGML_COMMIT="9b044a1dabb929ba14444fab3fdff5ddebe067ee"

DESCRIPTION="C++ TTS inference library with CPU/CUDA/Vulkan backends (qwentts.cpp)"
HOMEPAGE="https://github.com/ServeurpersoCom/qwentts.cpp"
SRC_URI="
	https://github.com/ServeurpersoCom/qwentts.cpp/archive/${MY_COMMIT}.tar.gz
		-> ${P}.gh.tar.gz
	https://github.com/ServeurpersoCom/ggml/archive/${MY_GGML_COMMIT}.tar.gz
		-> ${PN}-ggml-${MY_GGML_COMMIT:0:8}.gh.tar.gz
"

S="${WORKDIR}/qwentts.cpp-${MY_COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="cuda vulkan"

DEPEND="
	cuda? ( dev-util/nvidia-cuda-toolkit:= )
	vulkan? ( media-libs/vulkan-loader )
"
RDEPEND="${DEPEND}"
DEPEND+=" vulkan? ( dev-util/vulkan-headers )"
BDEPEND="vulkan? ( media-libs/shaderc dev-util/glslang )"

src_prepare() {
	# Populate ggml submodule directory from separately fetched tarball
	rmdir "${S}/ggml" || die
	mv "${WORKDIR}/ggml-${MY_GGML_COMMIT}" "${S}/ggml" || die
	cmake_src_prepare
}

src_configure() {
	# The bundled ggml is a fork; link it statically so nothing collides
	# with sci-ml/ggml (libggml*.so, ggml headers, ggml cmake config).
	local mycmakeargs=(
		-DQWEN_SHARED=ON
		-DBUILD_SHARED_LIBS=OFF
		-DCMAKE_POSITION_INDEPENDENT_CODE=ON
		-DGGML_CUDA=$(usex cuda)
		-DGGML_VULKAN=$(usex vulkan)
		-DGGML_BLAS=OFF
		-DGGML_NATIVE=OFF
		-DGGML_BACKEND_DL=OFF
		-DCMAKE_INSTALL_LIBDIR="$(get_libdir)"
	)
	use cuda && mycmakeargs+=(
		-DCMAKE_CUDA_ARCHITECTURES="75-virtual;80-virtual;86-real;89-real"
	)
	cmake_src_configure
}

src_install() {
	# No cmake_src_install: it would install the bundled ggml.
	dolib.so "${BUILD_DIR}/libqwen.so"
	insinto /usr/include/qwentts
	doins src/qwen.h

	newbin "${BUILD_DIR}/quantize" qwentts-quantize
	dobin "${BUILD_DIR}/qwen-codec"
	dobin "${BUILD_DIR}/qwen-tts"
	dobin "${BUILD_DIR}/tts-server"

	newinitd "${FILESDIR}"/qwen-tts.initd qwen-tts
	newconfd "${FILESDIR}"/qwen-tts.confd qwen-tts

	dodoc README.md
}
