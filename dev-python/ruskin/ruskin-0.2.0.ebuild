# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="MoE QLoRA fine-tuning straight from GGUF on 6-8 GB VRAM with expert streaming"
HOMEPAGE="https://github.com/williamkgmartin/ruskin"
SRC_URI="https://github.com/williamkgmartin/ruskin/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="datasets serve wandb"
# tests require CUDA hardware
RESTRICT="test"

RDEPEND="
	>=sci-ml/pytorch-2.14[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/pytorch-2.15[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-5.18[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-0.25[${PYTHON_SINGLE_USEDEP}]
	sci-ml/flash-linear-attention[${PYTHON_SINGLE_USEDEP}]
	serve? ( >=dev-python/ruskinfer-0.2.0[${PYTHON_SINGLE_USEDEP}] )
	datasets? ( >=sci-ml/datasets-3.0[${PYTHON_SINGLE_USEDEP}] )
	$(python_gen_cond_dep '
		>=dev-python/gguf-0.17[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.26[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.9[${PYTHON_USEDEP}]
		>=dev-python/pyarrow-17.0[${PYTHON_USEDEP}]
		>=dev-python/triton-3.8[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.4[${PYTHON_USEDEP}]
		>=sci-ml/tokenizers-0.20[${PYTHON_USEDEP}]
		wandb? ( >=dev-python/wandb-0.18[${PYTHON_USEDEP}] )
	')
"
