# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="An extension of Common Lisp that adds support for nondeterministic programming"
HOMEPAGE="https://github.com/swapneils/screamer"
# Quicklisp dist 2026-11-29 snapshot of the maintained fork (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/screamer/2026-11-29/screamer-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/screamer-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# tests need hu.dwim.stefil, which is not packaged
RESTRICT="test"

RDEPEND="${DEPEND}
	dev-lisp/alexandria
	dev-lisp/iterate
	dev-lisp/serapeum
	dev-lisp/trivia
"

src_prepare() {
	default
	# the test systems cannot be satisfied without hu.dwim.stefil
	rm -f screamer-tests.asd tests.lisp tests-experimental.lisp || die
}
