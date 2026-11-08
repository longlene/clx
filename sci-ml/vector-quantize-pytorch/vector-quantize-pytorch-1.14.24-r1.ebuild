# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Vector (and Scalar) Quantization, in Pytorch"
HOMEPAGE="https://github.com/lucidrains/vector-quantize-pytorch"
SRC_URI="https://github.com/lucidrains/vector-quantize-pytorch/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# sci-ml/pytorch is single-impl, so this package has to be too
RDEPEND="
	>=sci-ml/pytorch-2.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/einops-0.8.0[${PYTHON_USEDEP}]
		>=dev-python/einx-0.2.2[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	test? (
		$(python_gen_cond_dep '
			>=dev-python/ruff-0.4.2[${PYTHON_USEDEP}]
			>=dev-python/pytest-8.2.0[${PYTHON_USEDEP}]
			>=dev-python/pytest-cov-5.0.0[${PYTHON_USEDEP}]
		')
	)
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
