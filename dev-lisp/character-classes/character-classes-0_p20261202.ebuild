# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

COMMIT="8e0149ed2748ca8060e447d274809a50c2ee325f"

DESCRIPTION="POSIX and Unicode character classification predicates for Common Lisp"
HOMEPAGE="https://github.com/amno1/character-classes"
SRC_URI="https://github.com/amno1/character-classes/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/character-classes-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
