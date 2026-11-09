# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="kqueue compatibility library"
HOMEPAGE="https://github.com/mheily/libkqueue"
SRC_URI="https://github.com/mheily/libkqueue/archive/v${PV}.tar.gz -> ${P}.tar.gz"

# the library itself is ISC, include/sys/event.h is the FreeBSD one
LICENSE="ISC BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"
IUSE="static-libs"

src_configure() {
	local mycmakeargs=(
		# the install rules use CMAKE_INSTALL_FULL_* so the libdir has to be
		# corrected here to stay multilib-strict
		-DCMAKE_INSTALL_LIBDIR="$(get_libdir)"
		-DENABLE_SHARED=ON
		-DENABLE_STATIC="$(usex static-libs)"
		-DENABLE_TESTING=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	einstalldocs
	dodoc LICENSE
}
