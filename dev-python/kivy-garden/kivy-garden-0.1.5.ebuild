# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Manager for Kivy garden extension packages"
HOMEPAGE="
	https://github.com/kivy-garden/garden
	https://pypi.org/project/Kivy-Garden/
"
SRC_URI="https://github.com/kivy-garden/garden/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/garden-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/requests[${PYTHON_USEDEP}]
"

DOCS=( README.md LICENSE )

PATCHES=(
	"${FILESDIR}/${P}-system-setuptools.patch"
)
