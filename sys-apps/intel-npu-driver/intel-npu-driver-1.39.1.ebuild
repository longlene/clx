# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

NPU_COMPILER_ELF_COMMIT="5f0cf383811c2481fac8799b31bbe88d83e1562d"
# third_party/level-zero-npu-extensions submodule (intel/level-zero-vpu-extensions)
NPU_L0_EXTENSIONS_COMMIT="ddbf8d65e2e22150e23efd383839aa80f84d4dac"
# commit hashes from compiler/compiler_source.cmake
OPENVINO_COMPILER_COMMIT="f36b4c17f38cabca6d928606a1a0c996698fa5eb"
NPU_COMPILER_COMMIT="fb82376a2eaa7e2b418e661443f660847301b03a"
NPU_COMPILER_OPENVINO_COMMIT="88f8c6bf7c46bb2e3b3fc6c6c357a030a43c780c"
# npu_compiler submodule commits
NPU_COST_MODEL_COMMIT="13b2a659a49522738c2b5ca7ab77abe485f73b16"
# intel-staging/npu-compiler-llvm is the Intel-patched LLVM fork that
# npu_compiler's thirdparty/llvm-project submodule pins to; build from source
# to avoid the large set of MLIR API compatibility patches needed for system MLIR
NPU_COMPILER_LLVM_COMMIT="980c1ca33aad7bda278934cbb1e03268b92cf64e"

DESCRIPTION="Intel® NPU (Neural Processing Unit) Driver"
HOMEPAGE="https://github.com/intel/linux-npu-driver"
SRC_URI="
	https://github.com/intel/linux-npu-driver/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/openvinotoolkit/npu_compiler_elf/archive/${NPU_COMPILER_ELF_COMMIT}.tar.gz
		-> npu-compiler-elf-${NPU_COMPILER_ELF_COMMIT}.tar.gz
	https://github.com/intel/level-zero-vpu-extensions/archive/${NPU_L0_EXTENSIONS_COMMIT}.tar.gz
		-> level-zero-npu-extensions-${NPU_L0_EXTENSIONS_COMMIT}.tar.gz
	compiler? (
		https://github.com/openvinotoolkit/openvino/archive/${OPENVINO_COMPILER_COMMIT}.tar.gz
			-> openvino-compiler-src-${OPENVINO_COMPILER_COMMIT}.tar.gz
		https://github.com/openvinotoolkit/npu_compiler/archive/${NPU_COMPILER_COMMIT}.tar.gz
			-> npu-compiler-src-${NPU_COMPILER_COMMIT}.tar.gz
		https://github.com/openvinotoolkit/openvino/archive/${NPU_COMPILER_OPENVINO_COMMIT}.tar.gz
			-> openvino-npu-compiler-src-${NPU_COMPILER_OPENVINO_COMMIT}.tar.gz
		https://github.com/intel/npu-nn-cost-model/archive/${NPU_COST_MODEL_COMMIT}.tar.gz
			-> npu-nn-cost-model-${NPU_COST_MODEL_COMMIT}.tar.gz
		https://github.com/intel-staging/npu-compiler-llvm/archive/${NPU_COMPILER_LLVM_COMMIT}.tar.gz
			-> npu-compiler-llvm-${NPU_COMPILER_LLVM_COMMIT}.tar.gz
	)
"

S="${WORKDIR}"/linux-npu-driver-${PV}

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="compiler"

# libopenvino_intel_npu_compiler.so is a CMake MODULE (dlopen-only); SONAME is intentionally absent
QA_SONAME="usr/lib64/libopenvino_intel_npu_compiler.so"

# the NPU Level Zero extension headers come from the pinned submodule snapshot
# in SRC_URI (the driver includes them as <ze_graph_ext.h> relative to
# third_party/level-zero-npu-extensions, so /usr/include is not enough)
DEPEND="
	dev-cpp/yaml-cpp
"
# the Level Zero loader dlopen()s libze_intel_npu.so.<soversion> at runtime
RDEPEND="dev-libs/level-zero"

src_prepare() {
	default
	if use compiler; then
		eapply "${FILESDIR}"/compiler-offline-system-deps.patch
		local npu_compiler_dir="${WORKDIR}/npu_compiler-${NPU_COMPILER_COMMIT}"
		patch -d "${npu_compiler_dir}" -p1 \
			< "${FILESDIR}"/npu-compiler-disable-tests.patch || die
		patch -d "${npu_compiler_dir}" -p1 \
			< "${FILESDIR}"/npu-compiler-commit-hash-offline.patch || die
		patch -d "${npu_compiler_dir}" -p1 \
			< "${FILESDIR}"/npu-compiler-npureg-tblgen-link-tablegen.patch || die
		patch -d "${npu_compiler_dir}" -p1 \
			< "${FILESDIR}"/npu-compiler-gcc14-warnings.patch || die
		patch -d "${npu_compiler_dir}" -p1 \
			< "${FILESDIR}"/npu-compiler-llvm-instructions-include.patch || die
		# populate npu_compiler submodules from pre-downloaded archives
		rmdir "${npu_compiler_dir}/thirdparty/elf" && \
			ln -sv "${WORKDIR}/npu_compiler_elf-${NPU_COMPILER_ELF_COMMIT}" \
			"${npu_compiler_dir}/thirdparty/elf" || die
		rmdir "${npu_compiler_dir}/thirdparty/vpucostmodel" && \
			ln -sv "${WORKDIR}/npu-nn-cost-model-${NPU_COST_MODEL_COMMIT}" \
			"${npu_compiler_dir}/thirdparty/vpucostmodel" || die
		rmdir "${npu_compiler_dir}/thirdparty/llvm-project" && \
			ln -sv "${WORKDIR}/npu-compiler-llvm-${NPU_COMPILER_LLVM_COMMIT}" \
			"${npu_compiler_dir}/thirdparty/llvm-project" || die
		patch -d "${WORKDIR}/openvino-${NPU_COMPILER_OPENVINO_COMMIT}" -p1 \
			< "${FILESDIR}"/openvino-flatbuffers.patch || die
		patch -d "${WORKDIR}/openvino-${NPU_COMPILER_OPENVINO_COMMIT}" -p1 \
			< "${FILESDIR}"/openvino-xbyak-no-system-include.patch || die
	fi
	rmdir third_party/npu_compiler_elf && \
		ln -sv "${WORKDIR}"/npu_compiler_elf-${NPU_COMPILER_ELF_COMMIT} \
		third_party/npu_compiler_elf || die
	rmdir third_party/level-zero-npu-extensions && \
		ln -sv "${WORKDIR}"/level-zero-npu-extensions-${NPU_L0_EXTENSIONS_COMMIT} \
		third_party/level-zero-npu-extensions || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DENABLE_VALIDATION_BUILD=OFF
	)
	if use compiler; then
		mycmakeargs+=(
			-DENABLE_NPU_COMPILER_BUILD=ON
			"-DOPENVINO_EXTERNAL_SRC=${WORKDIR}/openvino-${OPENVINO_COMPILER_COMMIT}"
			"-DNPU_COMPILER_EXTERNAL_SRC=${WORKDIR}/npu_compiler-${NPU_COMPILER_COMMIT}"
			"-DNPU_COMPILER_OPENVINO_EXTERNAL_SRC=${WORKDIR}/openvino-${NPU_COMPILER_OPENVINO_COMMIT}"
		)
	fi
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dodoc LICENSE.md third-party-programs.txt
	if use compiler; then
		rm -rf "${ED}/var" || die
	fi
}
