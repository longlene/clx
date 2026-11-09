# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Single-header ANSI C immediate mode cross-platform GUI library"
HOMEPAGE="https://github.com/Immediate-Mode-UI/Nuklear"
SRC_URI="https://github.com/Immediate-Mode-UI/Nuklear/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# the repository is still called Nuklear, so that is what the archive root is
S="${WORKDIR}/Nuklear-${PV}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

src_install() {
	insinto /usr/include
	doins nuklear.h
	einstalldocs
}
