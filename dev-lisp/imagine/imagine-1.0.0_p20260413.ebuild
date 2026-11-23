# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_COMMIT="4636bc3efa2c74010eb1b843669dffc2f27dd636"

inherit common-lisp-3

DESCRIPTION="General image decoding and manipulation library"
HOMEPAGE="https://codeberg.org/shirakumo/imagine"
SRC_URI="https://codeberg.org/shirakumo/imagine/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}"/${PN}

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Deps of the imagine system plus imagine/{foreign-pointer,memory-region,raw,
# depot}. The per-format backends (imagine/png, imagine/jpeg-turbo, imagine/
# svg, ...) each pull in their own codec library and stay optional.
RDEPEND="${DEPEND}
	dev-lisp/cffi
	dev-lisp/closer-mop
	dev-lisp/depot
	dev-lisp/documentation-utils
	dev-lisp/memory-regions
	dev-lisp/nibbles
"

src_prepare() {
	default
	# imagine/test exists only to run the dev-lisp/parachute based tests
	sed -e '/defsystem imagine\/test/,$d' \
		-e '/(asdf:test-op :imagine\/test))/d' \
		-i ${PN}.asd || die
	rm -rf test test.lisp || die
}
