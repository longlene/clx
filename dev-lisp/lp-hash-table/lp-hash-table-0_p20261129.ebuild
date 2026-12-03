# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Pretty fast insertion-ordered linear-probing hash tables and sets"
HOMEPAGE="https://github.com/kchanqvq/lp-hash-table"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/lp-hash-table/2026-11-29/lp-hash-table-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/lp-hash-table-20261129-git"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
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
