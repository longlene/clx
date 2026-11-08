# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="This is a deprecated lightweight library that works as a connector to Binance public API."
HOMEPAGE="https://github.com/binance/binance-connector-python"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/pycryptodome-3.15.0[${PYTHON_USEDEP}]
	>=dev-python/requests-2.31.0[${PYTHON_USEDEP}]
	>=dev-python/websocket-client-1.6.3[${PYTHON_USEDEP}]
"

RESTRICT="test"

python_install() {
	distutils-r1_python_install
	# upstream packages examples/ at the top level of site-packages
	rm -rf "${ED}$(python_get_sitedir)/examples" || die
}
