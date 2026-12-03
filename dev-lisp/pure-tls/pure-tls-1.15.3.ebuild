# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Pure Common Lisp TLS 1.3 implementation"
HOMEPAGE="https://github.com/atgreen/pure-tls"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/pure-tls/2026-11-29/pure-tls-v${PV}.tgz -> ${P}.tgz"
S="${WORKDIR}/${PN}-v${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/bordeaux-threads
	dev-lisp/cl-base64
	dev-lisp/cl-cancel
	dev-lisp/cl-json
	dev-lisp/drakma
	dev-lisp/flexi-streams
	dev-lisp/hunchentoot
	dev-lisp/idna
	dev-lisp/ironclad
	dev-lisp/trivial-features
	dev-lisp/trivial-gray-streams
	dev-lisp/usocket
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
