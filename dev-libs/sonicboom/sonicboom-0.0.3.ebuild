# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( 23 )

# The tag archive leaves every submodule empty. Only the native-torch ones
# the build actually consumes are fetched:
#   cpuinfo  — add_subdirectory, backs c10::ThreadPool (required)
#   sleef    — ATen vec512 float headers include <sleef.h>
#   FP16     — include root next to sleef's
# third_party/llvm-project is deliberately NOT fetched: MLIR is linked from
# the system llvm-core/mlir:23 install (CMake MLIR_DIR/LLVM_DIR).
EGIT_REPO_URI="https://github.com/hardenedlinux/SonicBoom.git"
EGIT_COMMIT="v${PV}"
EGIT_SUBMODULES=(
	third_party/native-torch/third_party/cpuinfo
	third_party/native-torch/third_party/FP16
	third_party/native-torch/third_party/sleef
)

inherit cuda cmake git-r3 llvm-r2 toolchain-funcs

DESCRIPTION="C++/CUDA tensor runtime for LLM inference with Guile bindings"
HOMEPAGE="https://github.com/hardenedlinux/SonicBoom"

LICENSE="GPL-3+ MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda test vulkan"
RESTRICT="!test? ( test )"

RDEPEND="
	dev-scheme/guile
"
DEPEND="${RDEPEND}
	$(llvm_gen_dep '
		llvm-core/llvm:${LLVM_SLOT}=
		llvm-core/mlir:${LLVM_SLOT}
	')
	>=sys-devel/gcc-13
	cuda? ( dev-util/nvidia-cuda-toolkit )
"
BDEPEND="
	dev-build/soniccross
"

# CUDA 13 moved the legacy NVTX shim from include/nvToolsExt.h to
# include/nvtx3/nvToolsExt.h; make the include find it in both layouts.
# Packaged MLIR installs export only the aggregate libMLIR.so/libLLVM.so
# (not the per-library targets), so fall back to linking the aggregates.
# CUDA 13 removed the legacy libnvToolsExt.so (the shim is header-only),
# so only link it on CUDA <= 12.
PATCHES=(
	"${FILESDIR}/${P}-nvtx-legacy-include.patch"
	"${FILESDIR}/${P}-mlir-aggregate-linking.patch"
	"${FILESDIR}/${P}-nvtx-library-link.patch"
	"${FILESDIR}/${P}-mlir-asm-parser-link.patch"
)

pkg_setup() {
	llvm-r2_pkg_setup
}

src_configure() {
	tc-export CXX CC

	if use cuda; then
		cuda_add_sandbox
	fi

	local llvm_prefix
	llvm_prefix=$(get_llvm_prefix -d) || die

	local mycmakeargs=(
		-DCMAKE_BUILD_TYPE=Release
		-DMLIR_DIR="${llvm_prefix}/$(get_libdir)/cmake/mlir"
		-DLLVM_DIR="${llvm_prefix}/$(get_libdir)/cmake/llvm"
		-DSONICBOOM_USE_CUDA="$(usex cuda)"
		-DSONICBOOM_USE_VULKAN="$(usex vulkan)"
	)

	if use cuda; then
		# The CUDA kernels use sm_80+ tensor cores, so the default covers
		# Ampere..Ada. 'native' is not usable (GPU detection fails inside
		# the portage sandbox); override via CUDAARCHS, e.g. "89" or
		# "80 86 89 90 100 120" (Blackwell) or the token "all-major".
		# CMAKE_CUDA_ARCHITECTURES wants a semicolon-separated list.
		local cuda_archs="${CUDAARCHS:-80 86 89 90}"
		cuda_archs="${cuda_archs// /;}"

		mycmakeargs+=(
			-DCMAKE_CUDA_ARCHITECTURES="${cuda_archs}"
		)
	fi

	cmake_src_configure
}

src_test() {
	cmake_src_test
}

src_install() {
	# No install rules upstream: place the artifacts by hand.

	dolib.so "${BUILD_DIR}/core/libsonicboom.so"

	# core/include/sonicboom/ is the public API, capi/include/sonicboom/ the
	# C ABI header; both land under /usr/include/sonicboom/.
	# Stage with .gitkeep dropped, then install the merged tree in one go.
	local hdrs
	hdrs="${WORKDIR}/install-headers"
	rm -rf "${hdrs}"
	mkdir -p "${hdrs}"
	cp -r "${S}"/core/include/sonicboom "${hdrs}/"
	cp -r "${S}"/capi/include/sonicboom/. "${hdrs}/sonicboom/"
	find "${hdrs}" -name .gitkeep -delete

	insinto /usr/include
	doins -r "${hdrs}/sonicboom"

	# Guile bindings: run with guile -L /usr/share/sonicboom
	local scheme
	scheme="${WORKDIR}/install-scheme"
	rm -rf "${scheme}"
	mkdir -p "${scheme}"
	cp -r "${S}"/bindings/guile/scheme/sonicboom "${scheme}/"
	find "${scheme}" -name .gitkeep -delete

	insinto /usr/share/sonicboom
	doins -r "${scheme}/sonicboom"

	dodoc LICENSE NOTICE README.md
	dodoc LICENSES/ggml-MIT.txt
}
