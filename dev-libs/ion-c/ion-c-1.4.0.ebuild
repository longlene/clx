# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="A C implementation of Amazon Ion"
HOMEPAGE="https://github.com/amzn/ion-c"
SRC_URI="https://github.com/amazon-ion/ion-c/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"

PATCHES=(
	"${FILESDIR}/${P}-tests-option.patch"
)

SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

RDEPEND="${DEPEND}"

src_configure() {
	# upstream code leans on pre-GCC-14 leniency: ion_allocation.c copies with
	# memcpy(dst, cond ? "\0" : src->value, ...) mixing BYTE * and const char *,
	# and the ION_GET macro hands a uint64_t * to ion_stream_read_byte's byte
	# pointer. Keep those as the warnings they used to be.
	append-flags -Wno-error=incompatible-pointer-types

	local mycmakeargs=(
		# upstream has no such option; the tests option comes from our patch
		-DBUILD_TESTING=OFF
	)
	cmake_src_configure
}
