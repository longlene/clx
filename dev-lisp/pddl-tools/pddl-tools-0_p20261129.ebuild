# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Common lisp library for manipulating PDDL expressions"
HOMEPAGE="https://github.com/rpgoldman/pddl-tools"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/pddl-tools/2026-11-29/pddl-tools-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/pddl-tools-20261129-git"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/cl-dot
	dev-lisp/cl-json
	dev-lisp/cl-ppcre
	dev-lisp/fiveam
	dev-lisp/iterate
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
