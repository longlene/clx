# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# seaborn and statsmodels stop at python3_14.
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Reliable evaluation on reinforcement learning and machine learning benchmarks"
HOMEPAGE="https://github.com/google-research/rliable"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/absl-py-0.9.0[${PYTHON_USEDEP}]
	>=dev-python/arch-5.3.1[${PYTHON_USEDEP}]
	<dev-python/arch-8.0[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/pandas[${PYTHON_USEDEP}]
	dev-python/scipy[${PYTHON_USEDEP}]
	>=dev-python/seaborn-0.11.2[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
