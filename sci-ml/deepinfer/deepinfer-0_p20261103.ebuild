# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

COMMIT="a679bb86ce36e883a98a97733492b686e5b9a08e"
# nvidia vendor submodules, pinned by DeepInfer's vendor tree (Ascend variants skipped)
DEEPSELECT_COMMIT="bfa4507d935f17ebfc3d0f00ff7d3c9a4d0e5c18"
FLASHMLA_COMMIT="2e5429fc5653bab6e081f09477126f731882a6a9"
DEEPEP_COMMIT="f6aa38fe06cd4a0489e7730365d4e0114970a2f3"
DEEPGEMM_COMMIT="1fc9c66975ee322d628b3288534ca0e9ce12a64d"
# nested submodule pins (cutlass x2, DeepJIT x2; DeepSelect's cutlass pin is vestigial)
CUTLASS_FLA_COMMIT="4faf1a1568cf1e4ad8ff71846a13e16f2a6a6f6b"
CUTLASS_GEMM_COMMIT="f3fde58372d33e9a5650ba7b80fc48b3b49d40c8"
DEEPJIT_EP_COMMIT="cba802df081985141eeee36803685775c183a047"
DEEPJIT_GEMM_COMMIT="2efdab421e1cfb17fe8bc20e11ca72aa6d0e6c43"

DESCRIPTION="High-performance, large-scale inference framework for DeepSeek models"
HOMEPAGE="https://github.com/deepseek-ai/DeepInfer"
SRC_URI="
	https://github.com/deepseek-ai/DeepInfer/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/deepseek-ai/DeepSelect/archive/${DEEPSELECT_COMMIT}.tar.gz
		-> DeepSelect-${DEEPSELECT_COMMIT}.gh.tar.gz
	https://github.com/deepseek-ai/FlashMLA/archive/${FLASHMLA_COMMIT}.tar.gz
		-> FlashMLA-${FLASHMLA_COMMIT}.gh.tar.gz
	https://github.com/deepseek-ai/DeepEP/archive/${DEEPEP_COMMIT}.tar.gz
		-> DeepEP-${DEEPEP_COMMIT}.gh.tar.gz
	https://github.com/deepseek-ai/DeepGEMM/archive/${DEEPGEMM_COMMIT}.tar.gz
		-> DeepGEMM-${DEEPGEMM_COMMIT}.gh.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${CUTLASS_FLA_COMMIT}.tar.gz
		-> cutlass-${CUTLASS_FLA_COMMIT}.gh.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${CUTLASS_GEMM_COMMIT}.tar.gz
		-> cutlass-${CUTLASS_GEMM_COMMIT}.gh.tar.gz
	https://github.com/deepseek-ai/DeepJIT/archive/${DEEPJIT_EP_COMMIT}.tar.gz
		-> DeepJIT-${DEEPJIT_EP_COMMIT}.gh.tar.gz
	https://github.com/deepseek-ai/DeepJIT/archive/${DEEPJIT_GEMM_COMMIT}.tar.gz
		-> DeepJIT-${DEEPJIT_GEMM_COMMIT}.gh.tar.gz
"
S="${WORKDIR}/DeepInfer-${COMMIT}"

LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="test"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/einops[${PYTHON_USEDEP}]
		dev-python/ninja[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/orjson[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/pybind11[${PYTHON_USEDEP}]
		dev-python/pyzmq[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		dev-python/sympy[${PYTHON_USEDEP}]
		dev-python/tabulate[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		sci-ml/tokenizers[${PYTHON_USEDEP}]
	')
	dev-ml/tile-kernels[${PYTHON_SINGLE_USEDEP}]
	dev-python/posix-ipc[${PYTHON_SINGLE_USEDEP}]
	dev-python/tilelang[${PYTHON_SINGLE_USEDEP}]
	sci-ml/huggingface_hub[${PYTHON_SINGLE_USEDEP}]
	sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	sci-ml/xgrammar[${PYTHON_SINGLE_USEDEP}]
"
DEPEND="
	${RDEPEND}
	dev-build/ninja
	dev-libs/nccl
	dev-libs/safetensors
	dev-util/nvidia-cuda-toolkit
"
# The GitHub archive does not carry git submodules; place the pinned
# submodule archives where .gitmodules expects them.
src_unpack() {
	# A is the full distfile list in this portage; unpack them all
	unpack ${A}
	local spec name sha dst
	for spec in \
		"DeepSelect ${DEEPSELECT_COMMIT} vendor/DeepSelect" \
		"FlashMLA ${FLASHMLA_COMMIT} vendor/FlashMLA" \
		"DeepEP ${DEEPEP_COMMIT} vendor/DeepEP" \
		"DeepGEMM ${DEEPGEMM_COMMIT} vendor/DeepGEMM" \
	; do
		read -r name sha dst <<< "${spec}"
		# the main archive ships the (empty) submodule dirs; merge contents into
		# them (cp+rm: plain mv of a dir onto tmpfs dies "Device or resource busy")
		cp -a "${WORKDIR}/${name}-${sha}/." "${S}/${dst}/" || die
		rm -rf "${WORKDIR}/${name}-${sha}" || die
	done
	# nested submodules (their placeholder dirs are also empty in the archives)
	local nested
	for nested in \
		"cutlass-${CUTLASS_FLA_COMMIT} vendor/FlashMLA/csrc/3rdparty/cutlass" \
		"cutlass-${CUTLASS_GEMM_COMMIT} vendor/DeepGEMM/third-party/cutlass" \
		"DeepJIT-${DEEPJIT_EP_COMMIT} vendor/DeepEP/third-party/deep_jit" \
		"DeepJIT-${DEEPJIT_GEMM_COMMIT} vendor/DeepGEMM/third-party/deep_jit" \
	; do
		local src dst
		read -r src dst <<< "${nested}"
		cp -a "${WORKDIR}/${src}/." "${S}/${dst}/" || die
		rm -rf "${WORKDIR}/${src}" || die
	done
}

src_prepare() {
	# FILESDIR points at the (empty) workdir under ebuild runs; use the
	# overlay's absolute path
	patch -p1 -f < /usr/local/portage/sci-ml/deepinfer/files/deepinfer-0_p20261020-setup-py-syspath.patch || die
	# DeepEP hardcodes /usr/local/cuda for the CCCL headers; locate them via
	# CUDA_HOME (set in src_compile) with standard-path fallbacks
	patch -p1 -f < /usr/local/portage/sci-ml/deepinfer/files/deepinfer-0_p20261020-dep-ep-cuda-home.patch || die
	eapply_user
	# DeepEP's find_pkgs expects a <root>/{lib,include} NCCL tree; Gentoo
	# splits /usr/include and /usr/lib64, so build a shim of symlinks.
	local shim="${WORKDIR}/nccl-shim"
	mkdir -p "${shim}/lib" "${shim}/include" || die
	ln -sf /usr/include/nccl.h "${shim}/include/nccl.h" || die
	ln -sf /usr/include/nccl_device.h "${shim}/include/nccl_device.h" || die
	ln -sf /usr/include/nccl_device "${shim}/include/nccl_device" || die
	local f
	for f in /usr/lib64/libnccl.so*; do
		ln -sf "${f}" "${shim}/lib/" || die
	done
}

src_compile() {
	# upstream setup.py refuses to build CUDA without a conda/venv env var
	local -x VIRTUAL_ENV="${WORKDIR}"
	local -x NCCL_DIR="${WORKDIR}/nccl-shim"
	# portage installs the CUDA toolkit under ${EPREFIX}/opt/cuda
	local -x CUDA_HOME="${EPREFIX}/opt/cuda"
	# torch's default arch list compiles sm_100/sm_103 kernels whose fp8
	# sparse variants trip FlashMLA's register-spill checker; target the
	# system arch unless the user overrides in make.conf
	local -x TORCH_CUDA_ARCH_LIST="${TORCH_CUDA_ARCH_LIST:-8.9}"

	distutils-r1_src_compile

	# build the vendored nvidia kernel packages in place
	# note: at this pin the FlashMLA kernels are Blackwell-only (sm_100a/sm_103a)
	# and DeepGEMM/DeepEP GEMM/EP kernels are JIT-compiled at runtime (DeepJIT);
	# on other GPU classes the corresponding deepinfer features are unavailable
	cd "${S}/vendor/DeepSelect" || die
	DEEP_SELECT_BUILD_TARGET_PLATFORM=CUDA esetup.py build_ext --inplace
	cd "${S}/vendor/FlashMLA" || die
	# This FlashMLA pin builds Blackwell-only (sm_100a/sm_103a hardcoded);
	# its register-spill gate fails on non-reference toolchains, use the
	# upstream-provided env var to skip it
	FLASH_MLA_BUILD_TARGET_PLATFORM=CUDA FLASH_MLA_SKIP_REG_SPILL_CHECK=1 \
		esetup.py build_ext --inplace
	cd "${S}/vendor/DeepEP" || die
	esetup.py build_ext --inplace
	cd "${S}/vendor/DeepGEMM" || die
	DG_FORCE_BUILD=1 esetup.py build_ext --inplace
	cd "${S}" || die
}

src_install() {
	distutils-r1_src_install

	# install the vendored kernel packages (library-only, no scripts)
	local pkg
	for pkg in DeepSelect:deep_select FlashMLA:flash_mla DeepEP:deep_ep DeepGEMM:deep_gemm; do
		local name=${pkg#*:} dir=${pkg%%:*}
		local sitedir=$(python_get_sitedir)
		insinto "${sitedir#"$EPREFIX"}"
		doins -r "${S}/vendor/${dir}/${name}"
	done
}
