# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Fast and simple RL algorithms implemented in PyTorch"
HOMEPAGE="https://github.com/leggedrobotics/rsl_rl"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/tensordict-0.7.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/tensorboard[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.16.4[${PYTHON_USEDEP}]
		>=sci-ml/onnxscript-0.5.4[${PYTHON_USEDEP}]
		dev-python/gitpython[${PYTHON_USEDEP}]
		sci-ml/onnx[${PYTHON_USEDEP}]
	')
"


RESTRICT="test"
