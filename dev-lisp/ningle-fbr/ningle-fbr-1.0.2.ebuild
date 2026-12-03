# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="File-based router for Ningle"
HOMEPAGE="https://github.com/skyizwhite/ningle-fbr"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/ningle-fbr/2026-11-29/ningle-fbr-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/ningle-fbr-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/cl-ppcre
	dev-lisp/lack
	dev-lisp/ningle
	dev-lisp/trivial-system-loader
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
