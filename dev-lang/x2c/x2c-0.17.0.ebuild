# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Compiler and runtime for x2c, a C extension language"
HOMEPAGE="https://x2c-lang.dev"
SRC_URI="https://github.com/gwf/x2c/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# Vendored: minicoro.h (Unlicense or MIT-0), linenoise (BSD-2)
LICENSE="Apache-2.0 BSD-2 Unlicense"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Each libexec command embeds the content identity of the driver binary
# it was built with; stripping afterwards breaks the pair
# ("compiler identity mismatch").
RESTRICT="strip"

# The compiler translates x2c to C and invokes cc/ar to build programs.
RDEPEND="sys-devel/gcc"
BDEPEND="sys-apps/findutils"

src_configure() {
	# The repository's ./configure only checks build prerequisites; the
	# Makefile owns the build (and does not support autoconf-style
	# arguments, so default_src_configure must not run econf).
	./configure || die
}

src_compile() {
	emake commands
}

src_install() {
	# An installed prefix is a relocatable x2c home (bin, include, lib,
	# etc, libexec); it locates its own files through the resolved path
	# of the binary, so it lives under /opt and only the driver is
	# symlinked into PATH.
	emake install PREFIX=/opt/${PN} DESTDIR="${D}"

	# Belt and braces alongside RESTRICT: estrip drops the marked-file
	# list under this prefix so the whole matched set stays untouched.
	dostrip -x "/opt/${PN}"

	dosym "../../opt/${PN}/bin/${PN}" "/usr/bin/${PN}"

	einstalldocs
	dodoc NOTICE THIRD_PARTY.md
}
