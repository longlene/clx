# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Lightweight static memory allocation solver for hardware-accelerated ML"
HOMEPAGE="https://github.com/google/minimalloc"
SRC_URI="https://github.com/google/minimalloc/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="
	dev-cpp/abseil-cpp:=
	test? ( dev-cpp/gtest )
"
# Linked against the shared Abseil libraries; GoogleTest is only needed to
# build and run the unit tests.
RDEPEND="
	dev-cpp/abseil-cpp:=
"
# CMakeLists.txt requires CMake 3.25.1
BDEPEND="
	>=dev-build/cmake-3.25.1
"

PATCHES=( "${FILESDIR}/${P}-system-deps.patch" )

src_configure() {
	local mycmakeargs=(
		-DBUILD_TESTING="$(usex test)"
	)

	cmake_src_configure
}

src_install() {
	# Upstream has no install() rules at all; the project ships a single
	# command line tool that reads and writes CSV files.
	dobin "${BUILD_DIR}"/minimalloc

	einstalldocs
	# Not part of the default doc set.
	dodoc LICENSE

	docinto examples
	dodoc benchmarks/examples/*.csv

	# Input problems used by upstream's benchmarks/scripts/run-challenging.sh.
	docinto benchmarks
	dodoc benchmarks/challenging/*.csv
}
