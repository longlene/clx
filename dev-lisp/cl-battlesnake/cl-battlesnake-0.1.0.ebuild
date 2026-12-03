# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="A Common Lisp framework for building Battlesnake AIs"
HOMEPAGE="https://github.com/ispringle/cl-battlesnake"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-battlesnake/2026-11-29/cl-battlesnake-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-battlesnake-20261129-git"

LICENSE="0BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/clack
	dev-lisp/jzon
	dev-lisp/lack
	dev-lisp/woo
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
