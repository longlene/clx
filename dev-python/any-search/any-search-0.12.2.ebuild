# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# any-search lives in the otari monorepo; its version is the literal in
# src/any_search/__init__.py, which lags the repo tag.  The distfile is named
# after the repo tag so the gateway and any-fetch share the one tarball.
MY_PV="0.73.0"

DESCRIPTION="One interface to web search providers"
HOMEPAGE="
	https://github.com/mozilla-ai/otari/tree/main/any-search
	https://mozilla-ai.github.io/otari/
"
SRC_URI="https://github.com/mozilla-ai/otari/archive/refs/tags/v${MY_PV}.tar.gz -> otari-${MY_PV}.tar.gz"
S="${WORKDIR}/otari-${MY_PV}/any-search"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/httpx-0.28.1[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.14.1[${PYTHON_USEDEP}]
"

BDEPEND="
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
		dev-python/pytest-asyncio[${PYTHON_USEDEP}]
		dev-python/pytest-httpx[${PYTHON_USEDEP}]
	)
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
