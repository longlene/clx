# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Common Lisp bindings for libpam (Pluggable Authentication Modules)"
HOMEPAGE="https://github.com/calsys456/cl-pam"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-pam/2026-11-29/cl-pam-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-pam-20261129-git"

LICENSE="0BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/closer-mop
	dev-lisp/split-sequence
	sys-libs/pam
"

DOCS=( README.rst )
