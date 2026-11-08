# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

# upstream publishes the sdist under a hashed path rather than the canonical
# /packages/source/ layout, so pin the exact URL
SRC_URI="https://files.pythonhosted.org/packages/b3/0b/e19107202faa6afc3e38389fe778a97ca9d435b4739d5bb952a67a10faf5/alpaca-trade-api-${PV}.tar.gz -> ${P}.tar.gz"

DESCRIPTION="Alpaca API python client"
HOMEPAGE="https://github.com/alpacahq/alpaca-trade-api-python"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# inherit pypi derives S from the PEP 503 name (alpaca_trade_api), but the
# upstream sdist unpacks to the hyphenated form
S="${WORKDIR}/alpaca-trade-api-${PV}"

RDEPEND="
	<dev-python/aiohttp-4[${PYTHON_USEDEP}]
	<dev-python/requests-3[${PYTHON_USEDEP}]
	<dev-python/websocket-client-2[${PYTHON_USEDEP}]
	>=dev-python/deprecation-2.1.0[${PYTHON_USEDEP}]
	>=dev-python/msgpack-1.0.3[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-6.0.1[${PYTHON_USEDEP}]
	>=dev-python/aiohttp-3.8.3[${PYTHON_USEDEP}]
	>=dev-python/numpy-1.11.1[${PYTHON_USEDEP}]
	>=dev-python/pandas-0.18.1[${PYTHON_USEDEP}]
	>=dev-python/websocket-client-0.56.0[${PYTHON_USEDEP}]
	>=dev-python/websockets-9.0[${PYTHON_USEDEP}]
	>=dev-python/requests-2[${PYTHON_USEDEP}]
	>=dev-python/urllib3-1.24[${PYTHON_USEDEP}]
"

RESTRICT="test"

src_prepare() {
	# upstream's setup.py reads requirements/requirements.txt, which the sdist
	# does not ship (only the egg-info metadata does). Gentoo declares the
	# dependencies in the ebuild, so an empty file is enough.
	mkdir -p requirements || die
	: > requirements/requirements.txt || die
	: > requirements/requirements_test.txt || die
	distutils-r1_src_prepare
}
