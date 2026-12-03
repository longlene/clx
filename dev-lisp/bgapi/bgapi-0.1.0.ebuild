# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Silicon Labs BGAPI for Common Lisp"
HOMEPAGE="https://github.com/lispnik/bgapi"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/bgapi/2026-11-29/bgapi-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/bgapi-20261129-git"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/clingon
	dev-lisp/cxml
	dev-lisp/nibbles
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
