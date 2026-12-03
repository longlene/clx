# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Convert Gregorian date/time to the Chinese GanZhi sexagenary calendar"
HOMEPAGE="https://codeberg.org/cranej/cl-ganzhi"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-ganzhi/2026-11-29/cl-ganzhi-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-ganzhi-20261129-git"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/local-time
	dev-lisp/local-time-duration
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
