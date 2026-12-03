# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="A simple thread-safe way to collect game state on specific frames"
HOMEPAGE="https://github.com/Jach/frame-chronicle"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/frame-chronicle/2026-11-29/frame-chronicle-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/frame-chronicle-20261129-git"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/bordeaux-threads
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
