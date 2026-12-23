# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Cross-platform Python support for keyboards, mice and gamepads"
HOMEPAGE="
	https://github.com/zeth/inputs
	https://pypi.org/project/inputs/
"
SRC_URI="https://github.com/zeth/inputs/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

distutils_enable_tests pytest
