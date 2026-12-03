# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="A library to authenticate against system user accounts (PAM etc.)"
HOMEPAGE="https://shinmera.com/docs/system-auth"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/system-auth/2026-11-29/system-auth-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/system-auth-20261129-git"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/documentation-utils
	sys-libs/pam
"

src_install() {
	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	# einstalldocs skips LICENSE files
	local f
	for f in LICENSE* COPYING*; do
		[[ -e ${f} ]] && dodoc "${f}"
		done
	true
}
