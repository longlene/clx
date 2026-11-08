# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="pyharmonics"
HOMEPAGE="https://pypi.org/project/pyharmonics/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/pandas[${PYTHON_USEDEP}]
	dev-python/plotly[${PYTHON_USEDEP}]
	dev-python/yfinance[${PYTHON_USEDEP}]
"

# upstream deps with no ebuild yet: alpaca-trade-api, binance-connector, kaleido, ta

RESTRICT="test"
