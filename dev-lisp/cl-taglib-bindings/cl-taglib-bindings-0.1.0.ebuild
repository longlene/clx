# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Read and write metadata of audio files using Common Lisp (Taglib bindings)"
HOMEPAGE="https://forge.tedomum.net/dimucolor/cl-taglib-bindings"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-taglib-bindings/2026-11-29/cl-taglib-bindings-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-taglib-bindings-20261129-git"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/trivial-features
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
