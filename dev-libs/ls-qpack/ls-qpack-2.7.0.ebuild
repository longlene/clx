# Copyright 1999-2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="QPACK compression library for use with HTTP/3"
HOMEPAGE="https://github.com/litespeedtech/ls-qpack/"
SRC_URI="https://github.com/litespeedtech/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="static-libs"

PATCHES=(
	# bin/fuzz-decode.c does not compile with _FORTIFY_SOURCE enabled (this
	# toolchain turns it on by default): glibc's fortified open() wrapper trips
	# __open_too_many_args over the two-argument calls at lines 240 and 250.
	# It is an AFL harness, so it is simply not built any more.
	"${FILESDIR}/${P}-dont-build-fuzz-harness.patch"
)

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=$(usex !static-libs)
	)
	cmake_src_configure
}
