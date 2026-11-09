# Copyright 1999-2021 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="qLibc is a simple and powerful C library"
HOMEPAGE="http://wolkykim.github.io/qlibc"
SRC_URI="https://github.com/wolkykim/qlibc/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64"

RDEPEND="${DEPEND}"

src_configure() {
	econf --prefix=/usr
}

src_install() {
	# the generated src/Makefile does use $(DESTDIR), but it hardcodes its
	# install directories as absolute paths (INST_LIBDIR = /usr/lib64), which
	# would escape the staging dir; keeping them relative makes DESTDIR work
	emake -j1 install DESTDIR="${ED}" INST_INCDIR="usr/include" INST_LIBDIR="usr/$(get_libdir)"
}
