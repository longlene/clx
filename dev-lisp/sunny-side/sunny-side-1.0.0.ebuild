# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Minimal pure-Lisp Gherkin engine running scenarios as FiveAM tests"
HOMEPAGE="https://github.com/denzuko/sunny-side"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/sunny-side/2026-11-29/sunny-side-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/sunny-side-20261129-git"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cl-ppcre
	dev-lisp/fiveam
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
