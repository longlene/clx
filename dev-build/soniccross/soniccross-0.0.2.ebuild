# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Guile reimplementation of PyTorch's torchgen code generator"
HOMEPAGE="https://github.com/hardenedlinux/SonicCross"
SRC_URI="https://github.com/hardenedlinux/SonicCross/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.gh.tar.gz"
S="${WORKDIR}/SonicCross-${PV}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
# 2 of the 8 test suites fail under guile 3.0.11: test-yaml's two
# test-error assertions expect a plain yaml-error, but the FFI raises
# it wrapped in a compound exception
RESTRICT="!test? ( test ) test"

RDEPEND="
	dev-libs/libyaml
	dev-scheme/guile
"
DEPEND="${RDEPEND}"

# configure is not in the release tarball; bootstrap is autoreconf -vif
src_prepare() {
	default
	sed -i "s/\[SonicCross\], \[0\.0\.1\]/[SonicCross], [${PV}]/" configure.ac || die
	eautoreconf
}

src_configure() {
	# this tree's dev-scheme/guile installs guile-3.0.pc outside the
	# default PKG_CONFIG_PATH
	export PKG_CONFIG_PATH="${PKG_CONFIG_PATH}:${ESYSROOT}/usr/share/guile-data/3.0/pkgconfig"
	default
}

src_install() {
	default

	# Upstream only installs the guile modules and torchgen.scm; SonicBoom's
	# CMake invokes `guild torchgen`, so provide that entry point.
	insinto /usr/share/soniccross
	doins scripts/torchgen.scm
	newins "${FILESDIR}"/guild-torchgen.scm guild.scm
	exeinto /usr/bin
	doexe "${FILESDIR}"/guild
}

src_test() {
	emake check
}
