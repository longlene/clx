# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="a fast and light-weighted key-value store library"
HOMEPAGE="https://github.com/chxdeng/mabain"
SRC_URI="https://github.com/chxdeng/mabain/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

PATCHES=(
	"${FILESDIR}/${P}-install-destinations.patch"
)

DEPEND="
	dev-libs/jemalloc
	sys-libs/readline:=
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DENABLE_DEBUG=OFF
		-DMB_WERROR=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	einstalldocs
}
