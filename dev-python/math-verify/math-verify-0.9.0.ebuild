# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

PYPI_NAME=math_verify
inherit distutils-r1 pypi

DESCRIPTION="HuggingFace library for verifying mathematical answers"
HOMEPAGE="
	https://pypi.org/project/math-verify/
	https://github.com/huggingface/math-verify
"
# upstream tags (0.8.0, 1.0.0) do not line up with its PyPI releases, and this
# release exists only on PyPI
S="${WORKDIR}/${PYPI_NAME}-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/latex2sympy2-extended-1.11.0[${PYTHON_USEDEP}]
"
#BDEPEND="
#	test? (
#	)
#"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
