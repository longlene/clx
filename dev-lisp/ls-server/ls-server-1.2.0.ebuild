# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="HTTP server for the Lisp-Stat system"
HOMEPAGE="https://lisp-stat.dev"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/ls-server/2026-11-29/ls-server-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/ls-server-20261129-git"

LICENSE="Ms-PL"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/cl-ppcre
	dev-lisp/cl-who
	dev-lisp/data-frame
	dev-lisp/dfio
	dev-lisp/hunchentoot
	dev-lisp/plot
	dev-lisp/yason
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
