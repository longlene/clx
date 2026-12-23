# Copyright 2022 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COSMOCC_VERSION="${PV}"

DESCRIPTION="Freestanding cross-platform libc and runtime with a microkernel loader"
HOMEPAGE="https://justine.lol/cosmopolitan/"
SRC_URI="
	https://github.com/jart/cosmopolitan/archive/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/jart/cosmopolitan/releases/download/${COSMOCC_VERSION}/cosmocc-${COSMOCC_VERSION}.zip
"

LICENSE="Apache-2.0 ISC MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="app-arch/unzip"

src_unpack() {
	unpack ${P}.tar.gz
	mkdir -p "${S}"/.cosmocc/${COSMOCC_VERSION} || die
	pushd "${S}"/.cosmocc/${COSMOCC_VERSION} || die
	unpack cosmocc-${COSMOCC_VERSION}.zip
	popd || die
}

src_prepare() {
	default
	sed -e "s#3.9.2#${COSMOCC_VERSION}#" \
		-i Makefile
}

src_compile() {
	#MODE=dbg emake o/dbg/ape
	#MODE=dbg emake
	# The ape link uses cosmocc's own ld.bfd, which rejects -Wl,* host flags.
	LDFLAGS= emake MODE=fastbuild toolchain
}

src_install() {
	newbin o/fastbuild/ape/ape.elf ape
	einstalldocs
}
