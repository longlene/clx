# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Unified Common Lisp interface to LLM provider APIs"
HOMEPAGE="https://github.com/quasi/cl-llm-provider"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-llm-provider/2026-11-29/cl-llm-provider-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-llm-provider-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/alexandria
	dev-lisp/bordeaux-threads
	dev-lisp/cl-ppcre
	dev-lisp/dexador
	dev-lisp/serapeum
	dev-lisp/telos
	dev-lisp/yason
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
