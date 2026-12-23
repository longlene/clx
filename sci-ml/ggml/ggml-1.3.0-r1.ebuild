# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
ROCM_VERSION="7.2"
ROCM_MIN_VERSION=6.1  # src/ggml-hip/CMakeList.txt

inherit cmake cuda flag-o-matic python-any-r1 rocm toolchain-funcs

DESCRIPTION="Tensor library for machine learning"
HOMEPAGE="https://ggml.ai/"
SRC_URI="
	https://github.com/ggml-org/ggml/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

PATCHES=(
	"${FILESDIR}"/${PN}-1.3.0-system-shaderc.patch
)

LICENSE="MIT"
SLOT="0/${PV}"
KEYWORDS="~amd64 ~arm64"

X86_CPU_FLAGS=(
	amx_bf16
	amx_int8
	amx_tile
	avx
	avx_vnni
	avx2
	avx512_bf16
	avx512bw
	avx512f
	avx512vbmi
	avx512_vnni
	bmi2
	fma3
	f16c
	sse4_2
)
CPU_FLAGS=( "${X86_CPU_FLAGS[@]/#/cpu_flags_x86_}" )
IUSE="blas flexiblas ${CPU_FLAGS[*]} cuda opencl openmp openvino rdma rocm test vulkan"

REQUIRED_USE="rocm? ( ${ROCM_REQUIRED_USE} )"

unset X86_CPU_FLAGS CPU_FLAGS

RESTRICT="!test? ( test )"

RDEPEND="
	blas? ( virtual/cblas[flexiblas=] )
	cuda? (
		dev-util/nvidia-cuda-toolkit:=
	)
	opencl? (
		dev-libs/opencl-icd-loader
	)
	vulkan? (
		dev-util/spirv-tools
		media-libs/shaderc
		media-libs/vulkan-loader
	)
	rocm? (
		>=dev-util/hip-${ROCM_VERSION}:=
		>=sci-libs/hipBLAS-${ROCM_VERSION}:=
		>=sci-libs/rocBLAS-${ROCM_MIN_VERSION}:=
	)
	openvino? (
		sci-ml/openvino
	)
	rdma? ( sys-cluster/rdma-core )
"
DEPEND="${RDEPEND}
	opencl? ( dev-util/opencl-headers )
	openvino? ( dev-util/opencl-headers )
	vulkan? ( dev-util/vulkan-headers )
"

BDEPEND="
	opencl? ( ${PYTHON_DEPS} )
	vulkan? ( virtual/pkgconfig )
"

DOCS=( AUTHORS CONTRIBUTING.md docs/gguf.md README.md )

pkg_pretend() {
	[[ ${MERGE_TYPE} != binary ]] && use openmp && tc-check-openmp
}

pkg_setup() {
	use opencl && python-any-r1_pkg_setup
	[[ ${MERGE_TYPE} != binary ]] && use openmp && tc-check-openmp
}

src_prepare() {
	cmake_src_prepare
	use cuda && cuda_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DGGML_BUILD_EXAMPLES=OFF
		-DGGML_NATIVE=OFF
		-DGGML_RPC=ON
		# The RPC backend looks libibverbs up by itself and turns the RDMA
		# transport on whenever rdma-core happens to be installed, so the
		# switch has to be pinned here.
		-DGGML_RPC_RDMA=$(usex rdma)

		-DGGML_HIP_MMQ_MFMA=OFF
		-DGGML_LTO=OFF # only adds flags
		-DGGML_CCACHE=OFF

		# CPU Flags
		-DGGML_AMX_BF16=$(usex cpu_flags_x86_amx_bf16)
		-DGGML_AMX_INT8=$(usex cpu_flags_x86_amx_int8)
		-DGGML_AMX_TILE=$(usex cpu_flags_x86_amx_tile)
		-DGGML_AVX=$(usex cpu_flags_x86_avx)
		-DGGML_AVX_VNNI=$(usex cpu_flags_x86_avx_vnni)
		-DGGML_AVX2=$(usex cpu_flags_x86_avx2)
		-DGGML_AVX512_BF16=$(usex cpu_flags_x86_avx512_bf16)
		-DGGML_AVX512_VBMI=$(usex cpu_flags_x86_avx512vbmi)
		-DGGML_AVX512_VNNI=$(usex cpu_flags_x86_avx512_vnni)
		-DGGML_BMI2=$(usex cpu_flags_x86_bmi2)
		-DGGML_FMA=$(usex cpu_flags_x86_fma3)
		-DGGML_F16C=$(usex cpu_flags_x86_f16c)
		-DGGML_SSE42=$(usex cpu_flags_x86_sse4_2)

		-DGGML_BLAS=$(usex blas)
		-DGGML_CUDA=$(usex cuda)
		-DGGML_HIP=$(usex rocm)
		-DGGML_OPENMP=$(usex openmp)
		-DGGML_OPENVINO=$(usex openvino)
		-DGGML_VULKAN=$(usex vulkan)

		-DGGML_BUILD_TESTS=$(usex test)
	)

	if use cpu_flags_x86_avx512f || use cpu_flags_x86_avx512bw; then
		mycmakeargs+=( -DGGML_AVX512=ON )
	else
		mycmakeargs+=( -DGGML_AVX512=OFF )
	fi

	if use blas; then
		if use flexiblas; then
			mycmakeargs+=( -DGGML_BLAS_VENDOR=FlexiBLAS )
		else
			mycmakeargs+=(
				-DGGML_BLAS_VENDOR=Generic
				# https://cmake.org/cmake/help/latest/module/FindBLAS.html
				-DBLA_PREFER_PKGCONFIG=ON
				-DBLA_PKGCONFIG_BLAS=cblas
			)
		fi
	fi

	if use cuda; then
		mycmakeargs+=( -DGGML_CUDA_NCCL=OFF )

		# cuda.eclass's cuda_gccdir() hardcodes a "*pc-linux-gnu" bindir
		# pattern and returns a directory, not a compiler executable.
		# That breaks on non-x86 CHOSTs (e.g. aarch64-unknown-linux-gnu)
		# and doesn't satisfy CMake's FindCUDAToolkit, which requires
		# CUDAHOSTCXX to point at an actual compiler binary. Work it out
		# directly here instead.
		local -x CUDAHOSTCXX
		local cuda_vers cuda_ver gcc_bindir
		cuda_vers="$(cuda-config -s)" || die "cuda-config not found"
		for cuda_ver in ${cuda_vers}; do
			if has_version "=sys-devel/gcc-${cuda_ver}*"; then
				gcc_bindir="${EPREFIX}/usr/${CHOST}/gcc-bin/${cuda_ver%.*}"
			fi
		done
		[[ -d ${gcc_bindir} ]] || die "No installed gcc is compatible with CUDA (supported: ${cuda_vers})"
		CUDAHOSTCXX="${gcc_bindir}/gcc"
		[[ -x ${CUDAHOSTCXX} ]] || die "CUDAHOSTCXX is not executable: ${CUDAHOSTCXX}"

		# tries to recreate dev symlinks
		cuda_add_sandbox -w
		addpredict "/dev/char/"
	fi

	if use rocm; then
		rocm_use_hipcc
		mycmakeargs+=(
			-DAMDGPU_TARGETS=$(get_amdgpu_flags)
			-DCMAKE_HIP_FLAGS="$(test-flags-HIPCXX ${CXXFLAGS})"
			# cmake.eclass clears per-build-type flags for C/CXX only; drop CMake's "-O2 -g -DNDEBUG" for HIP
			-DCMAKE_HIP_FLAGS_${CMAKE_BUILD_TYPE^^}=
		)
	fi

	cmake_src_configure
}

src_test() {
	local CMAKE_SKIP_TESTS=()
	if use rocm; then
		check_amdgpu
		if use amdgpu_targets_gfx1031; then  # raise CUDA errors
			CMAKE_SKIP_TESTS+=(
				test-backend-ops
				test-opt
			)
		fi
	fi
	cmake_src_test
}
