# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_OPTIONAL=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=no
PYTHON_COMPAT=( python3_{13..15} )

inherit cmake distutils-r1

ONEDNN_CPU_COMMIT="12bc410b707814ea1e9082094cb2e930c9e6c319"
ONEDNN_GPU_COMMIT="6038ce6eadf35b5ffe268bd7017de4b149625147"
# TernOCL OpenCL kernels needed by the intel_gpu plugin's ocl_v2 int2
# FullyConnected impls (git submodule of openvino, empty in the archive).
TERNOCL_COMMIT="43ce83e1cdec77ecf83bf5680b1d4393d1b1e7e6"
CONTRIB_COMMIT="722735abbaec254d6ac883e1583db7d67100b20b"

DESCRIPTION="An open-source toolkit for optimizing and deploying AI inference"
HOMEPAGE="
	https://docs.openvino.ai/
	https://github.com/openvinotoolkit/openvino
"
SRC_URI="
	https://github.com/openvinotoolkit/openvino/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/openvinotoolkit/oneDNN/archive/${ONEDNN_CPU_COMMIT}.tar.gz -> oneDNN-${ONEDNN_CPU_COMMIT}.gh.tar.gz
	https://github.com/oneapi-src/oneDNN/archive/${ONEDNN_GPU_COMMIT}.tar.gz -> oneDNN-${ONEDNN_GPU_COMMIT}.gh.tar.gz
	https://github.com/libxsmm/TernOCL/archive/${TERNOCL_COMMIT}.tar.gz -> TernOCL-${TERNOCL_COMMIT}.gh.tar.gz
	contrib? ( https://github.com/openvinotoolkit/openvino_contrib/archive/${CONTRIB_COMMIT}.tar.gz
		-> openvino_contrib-${CONTRIB_COMMIT:0:7}.gh.tar.gz )
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="l0 opencl python contrib cuda test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

DEPEND="
	virtual/zlib
	>=dev-cpp/clhpp-2024.10.24
	dev-cpp/nlohmann_json
	dev-cpp/tbb
	dev-cpp/yaml-cpp
	dev-libs/ittapi
	dev-libs/mlas
	dev-libs/xbyak
	dev-libs/pugixml
	dev-libs/flatbuffers
	dev-libs/protobuf
	app-arch/snappy
	sci-ml/onnx
	l0? (
		dev-libs/level-zero
		dev-libs/level-zero-npu-extensions
	)
	opencl? ( virtual/opencl )
	cuda? (
		dev-libs/cutensor
		dev-cpp/gsl
		dev-libs/libfmt
	)
"
# sci-ml/oneDNN
RDEPEND="
	${DEPEND}
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/pybind11[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"

pkg_setup() {
	use python && python_setup
}

src_prepare() {
	default
	eapply \
		"${FILESDIR}"/openvino-disable-werror.patch \
		"${FILESDIR}"/010-openvino-change-install-paths.patch \
		"${FILESDIR}"/system-l0.patch \
		"${FILESDIR}"/system-mlas.patch \
		"${FILESDIR}"/system-ittapi.patch \
		"${FILESDIR}"/system-onnx.patch \
		"${FILESDIR}"/system-yaml-cpp.patch \
		"${FILESDIR}"/python-install-path.patch \
		"${FILESDIR}"/040-openvino-protobuf23-fix.patch \
		"${FILESDIR}"/050-openvino-protobuf-release-numbering.patch \
		"${FILESDIR}"/060-openvino-level-zero-1.33-qos.patch \
		"${FILESDIR}"/onednn-gpu-libdir.patch
	sed -e '/target_include_directories(openvino_core_dev SYSTEM INTERFACE/{s#SYSTEM ##}' \
		-i src/core/CMakeLists.txt
	sed -e '/target_include_directories/{s#SYSTEM PRIVATE#PRIVATE#}' \
		-i src/inference/CMakeLists.txt
	sed -e '/find_host_package(Flatbuffers/{s#QUIET NAMES#QUIET NAMES flatbuffers#}' \
		-i thirdparty/dependencies.cmake

	rmdir src/plugins/intel_cpu/thirdparty/onednn &&
		ln -sv "${WORKDIR}"/oneDNN-${ONEDNN_CPU_COMMIT} src/plugins/intel_cpu/thirdparty/onednn
	rmdir src/plugins/intel_gpu/thirdparty/onednn_gpu &&
		ln -sv "${WORKDIR}"/oneDNN-${ONEDNN_GPU_COMMIT} src/plugins/intel_gpu/thirdparty/onednn_gpu
	rmdir src/plugins/intel_gpu/thirdparty/TernOCL &&
		ln -sv "${WORKDIR}"/TernOCL-${TERNOCL_COMMIT} src/plugins/intel_gpu/thirdparty/TernOCL
	if use contrib ; then
		pushd "${WORKDIR}"/openvino_contrib-${CONTRIB_COMMIT} && eapply "${FILESDIR}"/contrib-dep.patch && popd
	fi
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DCMAKE_CXX_STANDARD=20
		-DCI_BUILD_NUMBER="${PV}-0-0"
		-DENABLE_CLANG_FORMAT=OFF
		-DENABLE_NCC_STYLE=OFF
		-DENABLE_TESTS=$(usex test)
		-DENABLE_INTEL_GPU=$(usex opencl)
		-DENABLE_INTEL_NPU=$(usex l0)
		-DENABLE_PKGCONFIG_GEN=ON
		-DENABLE_FUNCTIONAL_TESTS=$(usex test)
		-DENABLE_SAMPLES=OFF
		-DENABLE_SYSTEM_PUGIXML=ON
		-DENABLE_SYSTEM_FLATBUFFERS=ON
		-DENABLE_SYSTEM_TBB=ON
		-DENABLE_SYSTEM_OPENCL=$(usex opencl)
		-DENABLE_SYSTEM_PROTOBUF=ON
		-DENABLE_SYSTEM_LEVEL_ZERO=ON
		-DProtobuf_USE_STATIC_LIBS=OFF
		-DENABLE_SYSTEM_SNAPPY=ON
		-DENABLE_JS=OFF
		-DENABLE_PYTHON=$(usex python)
	)
	if use contrib ; then
		mycmakeargs+=(
			-DOPENVINO_EXTRA_MODULES="${WORKDIR}"/openvino_contrib-${CONTRIB_COMMIT}/modules
			-DBUILD_custom_operations=OFF
			-DBUILD_java_api=OFF
			-DBUILD_llama_cpp_plugin=OFF
			-DBUILD_nvidia_plugin=$(usex cuda)
			-DBUILD_openvino_code=OFF
			-DBUILD_token_merging=OFF
		)
		use cuda && mycmakeargs+=(
			-DCUDA_PATH="/opt/cuda"
		)
	fi
	cmake_src_configure
}

src_install() {
	cmake_src_install
	# The oneDNN-GPU ExternalProject sub-install honours DESTDIR while its
	# CMAKE_INSTALL_PREFIX is the (absolute) build-tree install dir, so its whole
	# prefix tree (static lib, headers, cmake configs, docs) lands under
	# ${D}/var/tmp/portage/... . Nothing installed below /usr refers to it.
	rm -rf "${D}/var" || die
	use python && python_optimize
}
