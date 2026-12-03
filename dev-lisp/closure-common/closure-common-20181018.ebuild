# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Shared code for the Closure CL libraries (encodings, characters)"
HOMEPAGE="https://common-lisp.net/project/closure/"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/closure-common/2018-10-18/${PN}-${PV}-git.tgz -> ${P}.tgz"
S="${WORKDIR}/closure-common-20181018-git"

LICENSE="LLGPL-2.1"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-lisp/babel
	dev-lisp/trivial-gray-streams
"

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
