# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Realtime 64bit ascii mandelbrot zoomer in Common Lisp"
HOMEPAGE="https://github.com/bonkzwonil/mandelascii"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/mandelascii/2026-11-29/mandelascii-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/mandelascii-20261129-git"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/bordeaux-threads
	dev-lisp/zpng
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
