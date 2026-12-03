# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Pure Lisp SVG renderer"
HOMEPAGE="https://github.com/calsys456/trivial-svg"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/trivial-svg/2026-11-29/trivial-svg-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/trivial-svg-20261129-git"

LICENSE="0BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/cl-ppcre
	dev-lisp/plump
	dev-lisp/serapeum
	dev-lisp/vecto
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
