# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_COMMIT="947ba80cb85484e2796ccba9cf725e2280910502"

inherit common-lisp-3

DESCRIPTION="Portable, drop-in REPL for interactive command lines"
HOMEPAGE="https://codeberg.org/shinmera/native-repl"
SRC_URI="https://codeberg.org/shinmera/native-repl/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}"/${PN}

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="${DEPEND}
	dev-lisp/deploy-command-line
	dev-lisp/dissect
	dev-lisp/documentation-utils
	dev-lisp/text-draw
	dev-lisp/trivial-arguments
	dev-lisp/trivial-custom-debugger
"
