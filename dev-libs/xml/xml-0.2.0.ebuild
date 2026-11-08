# Copyright 1999-2015 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Id$

EAPI=8

inherit cmake

DESCRIPTION="A simple, small and self contained xml parser"
HOMEPAGE="https://github.com/ooxi/xml.c"
SRC_URI="https://github.com/ooxi/xml.c/archive/release-${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}"/${PN}.c-release-${PV}

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

RDEPEND="${DEPEND}"

src_install() {
	dolib.a "${BUILD_DIR}/libxml.a"
	insinto /usr/include
	doins src/xml.h
	dodoc README.md
}
