# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Common Lisp bindings for the brotli compression library, with Gray streams API"
HOMEPAGE="https://codeberg.org/fsm/cl-brotli"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-brotli/2026-11-29/cl-brotli-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-brotli-20261129-git"

LICENSE="LGPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	app-arch/brotli:=
	dev-lisp/cffi
	dev-lisp/cl-octet-streams
	dev-lisp/trivial-gray-streams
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
