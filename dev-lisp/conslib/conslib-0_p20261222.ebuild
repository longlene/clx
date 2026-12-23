# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

COMMIT="a8d9a70974b1ad1f945aa955edca1e180c7bdf61"

DESCRIPTION="Shared libraries for consutils, cons-grep, and cons-sed (SBCL)"
HOMEPAGE="https://github.com/amno1/conslib"
SRC_URI="https://github.com/amno1/conslib/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/conslib-${COMMIT}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="selinux"

RDEPEND="
	dev-lisp/sbcl
	dev-lisp/character-classes
	selinux? ( sys-libs/libselinux )
"
