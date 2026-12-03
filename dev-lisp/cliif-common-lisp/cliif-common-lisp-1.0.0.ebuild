# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="JSON-like structured data interchange for command line interfaces"
HOMEPAGE="https://github.com/Xs-and-10s/cliif-common-lisp"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cliif-common-lisp/2026-11-29/cliif-common-lisp-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cliif-common-lisp-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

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
