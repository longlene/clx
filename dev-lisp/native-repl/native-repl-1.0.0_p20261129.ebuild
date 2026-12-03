# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Portable, drop-in REPL for interactive command lines"
HOMEPAGE="https://codeberg.org/shinmera/native-repl"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/native-repl/2026-11-29/native-repl-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/native-repl-20261129-git"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="${DEPEND}
	dev-lisp/deploy-command-line
	dev-lisp/dissect
	dev-lisp/documentation-utils
	dev-lisp/text-draw
	dev-lisp/trivial-arguments
	dev-lisp/trivial-custom-debugger
"
