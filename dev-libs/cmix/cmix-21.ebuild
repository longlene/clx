# Copyright 2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="A lossless data compression program aimed at optimizing compression ratio at"
HOMEPAGE="https://github.com/byronknoll/cmix"
SRC_URI="https://github.com/byronknoll/cmix/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

RDEPEND="${DEPEND}"

src_prepare() {
	default
	# the makefile pins clang++-17 and hardcodes -Ofast -march=native, and does
	# not look at the environment at all; use the toolchain and our flags
	sed -i -e 's/clang++-17/$(CXX)/' -e 's/-Ofast -march=native//' makefile || die
}

src_compile() {
	emake CC="$(tc-getCXX)" CXX="$(tc-getCXX)" \
		LFLAGS="-std=c++14 -Wall ${CXXFLAGS} ${LDFLAGS}"
}

src_install() {
	dobin cmix
	dodoc README
}
