# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Anti-aliasing and path drawing library for Common Lisp"
HOMEPAGE="https://gitlab.common-lisp.net/cl-vectors/cl-vectors"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/cl-vectors/2024-10-12/cl-vectors-20241012-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-vectors-20241012-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-lisp/zpb-ttf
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
