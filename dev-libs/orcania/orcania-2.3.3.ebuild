# Copyright 2019 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Potluck with different functions for different purposes that can be shared"
HOMEPAGE="https://github.com/babelouest/orcania"
SRC_URI="https://github.com/babelouest/orcania/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="LGPL-2.1"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

PATCHES=(
	# upstream forces -Werror; 2.3.3 has a handful of const-qualified pointer
	# assignments in src/orcania.c that would turn into hard errors
	"${FILESDIR}/${P}-no-werror.patch"
)

RDEPEND="${DEPEND}"
