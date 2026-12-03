# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="Common Lisp bindings for openDAQ"
HOMEPAGE="https://github.com/adolenc/cl-opendaq"
# Quicklisp dist 2026-11-29 source snapshot (upstream publishes no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-opendaq/2026-11-29/cl-opendaq-20261129-git.tgz
	-> ${P}.tgz"
S="${WORKDIR}/cl-opendaq-20261129-git"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/local-time
	dev-lisp/trivial-garbage
"

# The Lisp side is complete, but the native openDAQ library is NOT part of this
# snapshot: opendaq/runtime.lisp dlopens libopendaq-64-3.so / libcopendaq.so and
# fetch-binaries.lisp downloads them from the openDAQ GitHub releases on the
# first load unless OPENDAQ_NO_DOWNLOAD is set. Set
#   OPENDAQ_NO_DOWNLOAD=1
# to forbid that, and point the loader at a locally built/installed openDAQ.
# Package dev-libs/opendaq first if you want this to work out of the box.
