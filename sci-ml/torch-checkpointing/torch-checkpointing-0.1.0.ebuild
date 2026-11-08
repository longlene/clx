# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="High-performance distributed checkpointing library for PyTorch models"
HOMEPAGE="
	https://github.com/meta-pytorch/torch_checkpointing
"
SRC_URI="https://github.com/meta-pytorch/torch_checkpointing/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/torch_checkpointing-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/pytorch-2.6.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.4.3[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.6.0[${PYTHON_USEDEP}]
	')
"

# tests spawn distributed process groups and assume multi-GPU hardware
RESTRICT="test"
