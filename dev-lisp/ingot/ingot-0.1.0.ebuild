# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Git in Common Lisp: objects, packs, refs, commits, diffs, blame"
HOMEPAGE="https://github.com/genworks/ingot"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/ingot/2026-11-29/ingot-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/ingot-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/babel
	dev-lisp/bordeaux-threads
	dev-lisp/chipz
	dev-lisp/salza2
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
