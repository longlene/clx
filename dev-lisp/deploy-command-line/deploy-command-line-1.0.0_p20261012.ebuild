# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_COMMIT="2c72a46ea2cf6ae281536eb747c5f816327f1b24"

inherit common-lisp-3

DESCRIPTION="Interface for command line option handling in Deploy-based applications"
HOMEPAGE="https://codeberg.org/shinmera/deploy-command-line"
SRC_URI="https://codeberg.org/shinmera/deploy-command-line/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}"/${PN}

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="${DEPEND}
	dev-lisp/deploy
	dev-lisp/documentation-utils
	dev-lisp/form-fiddle
	dev-lisp/lambda-fiddle
	dev-lisp/text-draw
"
