# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Drawing library for Common Graphics"
HOMEPAGE="https://gitlab.com/Harleqin/arrows"
# Quicklisp archive snapshot; the original download host is gone
SRC_URI="http://beta.quicklisp.org/archive/arrows/2018-10-18/arrows-20181018-git.tgz -> ${P}.tgz"
S="${WORKDIR}/arrows-20181018-git"

LICENSE="CC0-1.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

src_install() {
	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	local f
	for f in LICENSE* COPYING*; do
		[[ -e ${f} ]] && dodoc "${f}"
		done
	true
}
