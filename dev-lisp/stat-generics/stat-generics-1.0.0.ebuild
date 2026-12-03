# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Generic function definitions for statistical operations"
HOMEPAGE="https://lisp-stat.dev"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/stat-generics/2026-11-29/stat-generics-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/stat-generics-20261129-git"

LICENSE="Ms-PL"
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
