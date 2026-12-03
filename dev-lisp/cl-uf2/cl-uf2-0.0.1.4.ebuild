# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Microsoft UF2 & BIN format convert tools"
HOMEPAGE="https://github.com/turtle-bazon/cl-uf2"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-uf2/2026-11-29/cl-uf2-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-uf2-20261129-git"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/clingon
	dev-lisp/iterate
	dev-lisp/metabang-bind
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
