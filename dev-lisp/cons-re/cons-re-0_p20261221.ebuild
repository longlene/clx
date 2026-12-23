# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

COMMIT="fee3ad84098bfa7970b7f86e9f2733c645a19dd3"

DESCRIPTION="BRE and ERE regexp engine over octets, with a DFA, SIMD and a JIT"
HOMEPAGE="https://github.com/amno1/cons-re"
SRC_URI="https://github.com/amno1/cons-re/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/cons-re-${COMMIT}"

LICENSE="GPL-3"
SLOT="0"
# sb-simd contrib is x86-64 only
KEYWORDS="~amd64"

RDEPEND="
	>=dev-lisp/sbcl-2.6.7
	dev-lisp/character-classes
"
