# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Fast and memory-efficient classical machine learning operators"
HOMEPAGE="
	https://pypi.org/project/flashlib/
	https://flashml-org.github.io/
	https://github.com/FlashML-org/flashlib
"
SRC_URI="https://github.com/FlashML-org/flashlib/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="cutedsl"

RDEPEND="
	>=sci-ml/pytorch-2.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/triton-3.6[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		cutedsl? (
			>=dev-python/nvidia-cutlass-dsl-4.4[${PYTHON_USEDEP}]
			<dev-python/nvidia-cutlass-dsl-4.7[${PYTHON_USEDEP}]
		)
		dev-python/tqdm[${PYTHON_USEDEP}]
	')
"
#BDEPEND="
#	test? (
#	)
#"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
