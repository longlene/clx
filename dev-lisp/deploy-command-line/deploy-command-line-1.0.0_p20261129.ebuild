# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Interface for command line option handling in Deploy-based applications"
HOMEPAGE="https://codeberg.org/shinmera/deploy-command-line"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/deploy-command-line/2026-11-29/deploy-command-line-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/deploy-command-line-20261129-git"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="${DEPEND}
	dev-lisp/deploy
	dev-lisp/documentation-utils
	dev-lisp/form-fiddle
	dev-lisp/lambda-fiddle
	dev-lisp/text-draw
"
