# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="A library implementing a simple deprecation mechanism"
HOMEPAGE="https://codeberg.org/shinmera/trivial-deprecate"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/trivial-deprecate/2026-11-29/trivial-deprecate-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/trivial-deprecate-20261129-git"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="${DEPEND}
"
