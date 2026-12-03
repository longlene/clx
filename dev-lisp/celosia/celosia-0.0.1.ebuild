# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Tool for handling SMS Graphics Compression/Decompression"
HOMEPAGE="https://git.sr.ht/~jungy/celosia"
# Quicklisp dist 2026-11-29 source snapshot (upstream publishes no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/celosia/2026-11-29/celosia-20261129-git.tgz
	-> ${P}.tgz"
S="${WORKDIR}/celosia-20261129-git"

# Hippocratic License 3.0 plus the author's AI-use addendum (not DFSG-free).
# License text: ${FILESDIR} is not enough -- see /usr/local/portage/licenses/
LICENSE="Hippocratic-3.0-AI"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="mirror test"
