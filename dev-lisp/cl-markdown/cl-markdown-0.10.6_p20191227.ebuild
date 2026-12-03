# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Common Lisp Markdown compiler"
HOMEPAGE="https://common-lisp.net/project/cl-markdown/"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/cl-markdown/2019-12-27/cl-markdown-20191227-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-markdown-20191227-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-lisp/anaphora
	dev-lisp/cl-containers
	dev-lisp/cl-ppcre
	dev-lisp/dynamic-classes
	dev-lisp/metabang-bind
	dev-lisp/metatilities-base
"

src_prepare() {
	default
	# test/comparison systems need lift, lml2, trivial-shell
	rm -f cl-markdown-test.asd cl-markdown-comparisons.asd || die
}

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
