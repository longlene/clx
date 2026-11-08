# Copyright 1999-2016 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Id$

EAPI=8

inherit cmake

DESCRIPTION="The ultimate socket library for C and C++"
HOMEPAGE="https://github.com/dermesser/libsocket"
SRC_URI="https://github.com/dermesser/libsocket/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD-2"

PATCHES=(
	"${FILESDIR}/${P}-libdir.patch"
)
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

RDEPEND="${DEPEND}"
