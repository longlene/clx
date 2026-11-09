# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI="8"

inherit cmake

if [[ "${PV}" == "9999" ]]; then
	inherit git-r3

	EGIT_REPO_URI="https://github.com/nemtrif/utfcpp"
	EGIT_SUBMODULES=()
fi

DESCRIPTION="UTF-8 C++ library"
HOMEPAGE="https://github.com/nemtrif/utfcpp"
if [[ "${PV}" != "9999" ]]; then
	SRC_URI="https://github.com/nemtrif/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"
fi

LICENSE="Boost-1.0"
SLOT="0"
KEYWORDS="amd64 arm arm64 ppc ppc64 sparc x86 ~loong ~riscv"
IUSE="test"
RESTRICT="!test? ( test )"

src_unpack() {
	if [[ "${PV}" != "9999" ]]; then
		default
		return
	fi

	# Only the live ebuild still needs the ftest framework as an external
	# submodule: since 4.2.1 the release tarballs ship tests/ftest.h, and the
	# extern/ftest directory the symlink below points at is gone.
	git-r3_src_unpack

	if use test; then
		git-r3_fetch https://github.com/nemtrif/ftest refs/heads/master
		git-r3_checkout https://github.com/nemtrif/ftest "${WORKDIR}/ftest"
	fi

	rmdir "${S}/extern/ftest" || die
	ln -s ../../ftest "${S}/extern/ftest" || die
}

src_configure() {
	local mycmakeargs=(
		-DUTF8_SAMPLES=OFF
		-DUTF8_TESTS=$(usex test ON OFF)
	)

	cmake_src_configure
}
