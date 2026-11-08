# Copyright 1999-2017 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Cross-platform C library for reading values from and writing values to .xlsx"
HOMEPAGE="https://github.com/brechtsanders/xlsxio"
SRC_URI="https://github.com/brechtsanders/xlsxio/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"
IUSE="doc example static-libs tools"

PATCHES=(
	"${FILESDIR}/${P}-libdir.patch"
)

DEPEND="
	dev-libs/libzip
	dev-libs/expat
	doc? ( app-text/doxygen )
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
	-DBUILD_STATIC=$(usex static-libs)
	-DBUILD_TOOLS=$(usex tools)
	-DBUILD_EXAMPLES=$(usex example)
	-DBUILD_DOCUMENTATION=$(usex doc)
	-DWITH_LIBZIP=ON
	)
	cmake_src_configure
}
