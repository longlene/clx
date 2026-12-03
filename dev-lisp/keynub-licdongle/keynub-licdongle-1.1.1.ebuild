# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

MY_P="keynub-licdongle-20261129-git"

DESCRIPTION="CFFI bindings for the KeyNub License Dongle"
HOMEPAGE="https://www.keynub.com/developers/common-lisp/"
# Quicklisp dist 2026-11-29 source snapshot; the snapshot is the whole KeyNub
# SDK, the Common Lisp bindings live in bindings/common-lisp/.
SRC_URI="http://beta.quicklisp.org/archive/keynub-licdongle/2026-11-29/keynub-licdongle-20261129-git.tgz
	-> ${P}.tgz"
S="${WORKDIR}/${MY_P}/bindings/common-lisp"

# natives/ ships closed-source prebuilt libraries under natives/BINARY-LICENSE.txt
LICENSE="Apache-2.0 KeyNub-Binary"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="strip test"

RDEPEND="
	dev-lisp/babel
	dev-lisp/cffi
"

keynub_native_dir() {
	case "${ARCH}" in
		amd64) echo linux-x64 ;;
		arm64) echo linux-arm64 ;;
		*) die "no prebuilt KeyNub native library for ARCH=${ARCH}" ;;
	esac
}

src_install() {
	# src/library.lisp dlopens "libkeynub_licdongle_flat.so" (bare soname
	# fallback) when no natives/<platform>/ dir sits next to the sources
	dolib.so "${WORKDIR}/${MY_P}/natives/$(keynub_native_dir)/libkeynub_licdongle_flat.so"

	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	dodoc LICENSE CHANGELOG.md
}
