# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="XML Stream PAttern Matcher - regexp-like pattern matching on XML"
HOMEPAGE="https://common-lisp.net/project/cl-xmlspam/"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/cl-xmlspam/2010-10-06/${PN}-${PV}-http.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-xmlspam-20101006-http"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-lisp/cl-ppcre
	dev-lisp/cxml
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
