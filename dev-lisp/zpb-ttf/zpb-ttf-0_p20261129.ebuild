# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="TrueType font file parser"
HOMEPAGE="https://github.com/zk-phi/zpb-ttf"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/zpb-ttf/2026-11-29/zpb-ttf-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/zpb-ttf-20261129-git"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

src_install() {
	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	local f
	for f in LICENSE* COPYING*; do
		[[ -e ${f} ]] && dodoc "${f}"
		done
	true
}
