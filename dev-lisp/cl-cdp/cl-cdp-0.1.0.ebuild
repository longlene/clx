# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Chrome DevTools Protocol (CDP) client for Common Lisp"
HOMEPAGE="https://github.com/SkyWriter/cl-cdp"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-cdp/2026-11-29/cl-cdp-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-cdp-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/bordeaux-threads
	dev-lisp/cl-ppcre
	dev-lisp/dexador
	dev-lisp/split-sequence
	dev-lisp/websocket-driver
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
