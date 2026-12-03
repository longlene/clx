# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Declarative binary structure encoding and decoding for Common Lisp"
HOMEPAGE="https://github.com/bohonghuang/binstruct"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/binstruct/2026-11-29/binstruct-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/binstruct-20261129-git"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="${DEPEND}
	dev-lisp/alexandria
	dev-lisp/float-features
	dev-lisp/parsonic
"
