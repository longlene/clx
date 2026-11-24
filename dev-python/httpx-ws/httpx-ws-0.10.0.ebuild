# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Websocket client for httpx, with an ASGI test client"
HOMEPAGE="
	https://frankie567.github.io/httpx-ws/
	https://github.com/frankie567/httpx-ws
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/anyio-4.10[${PYTHON_USEDEP}]
		>=dev-python/httpcore-1.0.4[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.23.1[${PYTHON_USEDEP}]
		dev-python/wsproto[${PYTHON_USEDEP}]
	')
"

# The upstream addopts turn on --cov, so pytest-cov is not optional here; the
# suite serves the ASGI app it tests through uvicorn.
BDEPEND="
	test? (
		>=dev-python/pytest-cov-4[${PYTHON_USEDEP}]
		dev-python/starlette[${PYTHON_USEDEP}]
		dev-python/uvicorn[${PYTHON_USEDEP}]
	)
"

distutils_enable_tests pytest
