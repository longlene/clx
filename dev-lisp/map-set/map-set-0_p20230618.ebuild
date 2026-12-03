# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Sets represented as hash tables or lists"
HOMEPAGE="https://bitbucket.org/tarballs_are_good/map-set"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/map-set/2023-06-18/map-set-20230618-git.tgz -> ${P}.tgz"
S="${WORKDIR}/map-set-20230618-git"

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
