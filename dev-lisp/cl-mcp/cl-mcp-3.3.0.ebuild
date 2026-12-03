# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Model Context Protocol server for Common Lisp"
HOMEPAGE="https://github.com/cl-ai-project/cl-mcp"
SRC_URI="https://github.com/cl-ai-project/cl-mcp/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="${DEPEND}
	dev-lisp/alexandria
	dev-lisp/bordeaux-threads
	dev-lisp/cl-ppcre
	dev-lisp/eclector
	dev-lisp/hunchentoot
	dev-lisp/named-readtables
	dev-lisp/usocket
	dev-lisp/yason
"
