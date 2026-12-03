# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Portable access to arglists, docstrings and source locations"
HOMEPAGE="http://github.com/melisgl/dref"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/dref/2026-11-29/dref-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/dref-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/autoload
	dev-lisp/closer-mop
	dev-lisp/mgl-pax
	dev-lisp/named-readtables
	dev-lisp/pythonic-string-reader
"

src_prepare() {
	default
	# test/doc ASDF systems whose dependencies are not packaged
	rm -f "dref-test.asd" || die
}

src_install() {
	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	# einstalldocs skips LICENSE files
	local f
	for f in LICENSE* COPYING*; do
		[[ -e ${f} ]] && dodoc "${f}"
		done
	true
}
