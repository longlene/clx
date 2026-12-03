# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Common Lisp bindings for the Z3 SMT solver"
HOMEPAGE="https://github.com/mister-walter/cl-z3"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-z3/2026-11-29/cl-z3-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-z3-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/flexi-streams
	dev-lisp/parse-float
	dev-lisp/trivia
	dev-lisp/trivial-garbage
	sci-mathematics/z3:=
"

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
