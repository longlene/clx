# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Low-VRAM MoE inference engine with native GGUF LoRA serving"
HOMEPAGE="https://github.com/williamkgmartin/ruskinfer"
SRC_URI="https://github.com/williamkgmartin/ruskinfer/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="fi sgl"
# tests need CUDA hardware and/or real model checkpoints
RESTRICT="test"

DEPEND="
	>=sci-ml/pytorch-2.14[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/pytorch-2.15[${PYTHON_SINGLE_USEDEP}]
"
RDEPEND="
	${DEPEND}
	>=sci-ml/torchvision-0.29[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/torchvision-0.30[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-5.18[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/transformers-6[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-1.5[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/huggingface_hub-2[${PYTHON_SINGLE_USEDEP}]
	~dev-python/flashlib-0.4.0[${PYTHON_SINGLE_USEDEP}]
	fi? ( ~sci-ml/flashinfer-0.6.18_p1[${PYTHON_SINGLE_USEDEP}] )
	sgl? ( ~sci-ml/sglang-kernel-0.4.9[${PYTHON_SINGLE_USEDEP}] )
	$(python_gen_cond_dep '
		>=sci-ml/modelscope-1.37[${PYTHON_USEDEP}]
		<sci-ml/modelscope-2[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.6[${PYTHON_USEDEP}]
		<sci-ml/safetensors-1[${PYTHON_USEDEP}]
		>=sci-ml/tvm-ffi-0.1.16[${PYTHON_USEDEP}]
		<sci-ml/tvm-ffi-0.2[${PYTHON_USEDEP}]
		>=dev-python/einops-0.8[${PYTHON_USEDEP}]
		<dev-python/einops-1[${PYTHON_USEDEP}]
		>=dev-python/fastapi-0.115[${PYTHON_USEDEP}]
		<dev-python/fastapi-1[${PYTHON_USEDEP}]
		dev-python/msgpack[${PYTHON_USEDEP}]
		>=dev-python/numpy-2.0[${PYTHON_USEDEP}]
		<dev-python/numpy-3[${PYTHON_USEDEP}]
		>=dev-python/openai-2[${PYTHON_USEDEP}]
		<dev-python/openai-3[${PYTHON_USEDEP}]
		dev-python/partial-json-parser[${PYTHON_USEDEP}]
		>=dev-python/pillow-10[${PYTHON_USEDEP}]
		<dev-python/pillow-13[${PYTHON_USEDEP}]
		dev-python/prompt-toolkit[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.9[${PYTHON_USEDEP}]
		<dev-python/pydantic-3[${PYTHON_USEDEP}]
		>=dev-python/pyzmq-27[${PYTHON_USEDEP}]
		<dev-python/pyzmq-28[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66[${PYTHON_USEDEP}]
		>=dev-python/triton-3.6[${PYTHON_USEDEP}]
		<dev-python/triton-3.9[${PYTHON_USEDEP}]
		>=dev-python/uvicorn-0.30[${PYTHON_USEDEP}]
		<dev-python/uvicorn-1[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	dev-build/ninja
	dev-util/nvidia-cuda-toolkit
"
