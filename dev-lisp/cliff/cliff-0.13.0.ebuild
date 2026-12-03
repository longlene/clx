# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="CLI library for Common Lisp. Handles args, env vars, and conf"
HOMEPAGE="https://github.com/djha-skin/cliff"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cliff/2026-11-29/cliff-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cliff-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/arrows
	dev-lisp/cl-ppcre
	dev-lisp/cl-reexport
	dev-lisp/dexador
	dev-lisp/nrdl
	dev-lisp/quri
	dev-lisp/trivial-features
	dev-lisp/trivial-package-local-nicknames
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
