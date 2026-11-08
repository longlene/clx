# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="NumPy aware dynamic Python compiler using LLVM"
HOMEPAGE="
	https://numba.pydata.org/
	https://github.com/numba/numba
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	~dev-python/llvmlite-0.50.0[${PYTHON_USEDEP}]
	<dev-python/numpy-2.6[${PYTHON_USEDEP}]
	>=dev-python/numpy-1.22[${PYTHON_USEDEP}]
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	>=dev-python/setuptools-64[${PYTHON_USEDEP}]
"

# the numba test suite is a multi-hour codegen battery over every backend
RESTRICT="test"
