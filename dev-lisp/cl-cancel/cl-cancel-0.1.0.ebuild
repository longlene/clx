# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Cancellation propagation library for Common Lisp with deadlines and timeouts"
HOMEPAGE="https://github.com/atgreen/cl-cancel"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-cancel/2026-11-29/cl-cancel-v${PV}.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-cancel-v0.1.0"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/atomics
	dev-lisp/bordeaux-threads
	dev-lisp/precise-time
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
