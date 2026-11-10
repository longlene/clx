# Copyright 1999-2014 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit flag-o-matic toolchain-funcs

DESCRIPTION="A small self-contained alternative to readline and libedit"
HOMEPAGE="https://github.com/antirez/linenoise"
SRC_URI="https://github.com/antirez/linenoise/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

RDEPEND="${DEPEND}"

pkg_pretend() {
	append-cflags -fPIC
}

src_compile() {
	tc-export CC

	# upstream ships a Makefile that only builds the example and the test
	# binary; the 1.x patch that taught it to build a library does not apply to
	# 2.0 anymore, so do it here
	${CC} ${CFLAGS} -fPIC -c linenoise.c -o linenoise.o || die
	${CC} ${CFLAGS} ${LDFLAGS} -shared -Wl,-soname,liblinenoise.so.2 \
		linenoise.o -o liblinenoise.so.${PV} || die
	ln -sfn liblinenoise.so.${PV} liblinenoise.so.2 || die
	ln -sfn liblinenoise.so.2 liblinenoise.so || die
}

src_install() {
	dolib.so liblinenoise.so.${PV}
	dosym liblinenoise.so.${PV} /usr/$(get_libdir)/liblinenoise.so.2
	dosym liblinenoise.so.2 /usr/$(get_libdir)/liblinenoise.so
	insinto /usr/include
	doins linenoise.h
	dodoc README.markdown LICENSE
}
