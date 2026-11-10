# Copyright 1999-2015 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Id$

EAPI=8

inherit cmake

DESCRIPTION="very light C xml parser library"
HOMEPAGE="http://www.libroxml.net/"
SRC_URI="https://github.com/blunderer/libroxml/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="LGPL-2.1"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"
IUSE="static-libs"

RDEPEND="${DEPEND}"

PATCHES=(
	# -fno-common by default: the header must only declare the pool head
	"${FILESDIR}/${P}-head-cell-extern.patch"
)

src_prepare() {
	# cmake_src_prepare calls default_src_prepare itself, which applies PATCHES;
	# calling default here as well would apply them twice
	cmake_src_prepare

	# upstream hardcodes DESTINATION lib (as "lib", "lib/" and "lib/pkgconfig",
	# and install() is written with a space before the paren), so patch all of
	# them to honour CMAKE_INSTALL_LIBDIR
	sed -i "/install/ s:DESTINATION lib:DESTINATION \${CMAKE_INSTALL_LIBDIR}:g" \
		CMakeLists.txt || die

}

src_configure() {
	local mycmakeargs=(
		-DCMAKE_INSTALL_LIBDIR="$(get_libdir)"
		# unittest builds several copies of the same sources with different
		# CONFIG_XML_* defines, and since -fno-common is the default those
		# tentative definitions collide:
		#   ld: multiple definition of '_nb_node'
		-DBUILD_TESTING=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	use static-libs || find "${ED}" -name '*.a' -delete || die
}
