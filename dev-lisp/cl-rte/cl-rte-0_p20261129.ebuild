# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Regular type expressions implementation"
HOMEPAGE="https://github.com/jimka2001/cl-rte"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-rte/2026-11-29/cl-rte-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-rte-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/adjuvant
	dev-lisp/cl-yacc
	dev-lisp/closer-mop
	dev-lisp/lisp-types
	dev-lisp/ndfa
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
