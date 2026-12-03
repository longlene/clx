# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Datadog APM client library"
HOMEPAGE="https://github.com/DataDog/dd-trace-py/issues"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	<dev-python/opentelemetry-api-2[${PYTHON_USEDEP}]
	<dev-python/wrapt-3[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-api-1[${PYTHON_USEDEP}]
	>=dev-python/wrapt-1[${PYTHON_USEDEP}]
"

# upstream deps with no ebuild yet: bytecode, ddtrace-internal, envier

RESTRICT="test"

BDEPEND="
	>=dev-python/cmake-3.24[${PYTHON_USEDEP}]
	>=dev-python/cython-3
	>=dev-python/setuptools-64[${PYTHON_USEDEP}]
	>=dev-python/setuptools_scm-7[${PYTHON_USEDEP}]
"
