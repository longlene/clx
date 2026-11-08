# Copyright 2022 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="High performance WebAssembly Virtual Machine"
HOMEPAGE="https://github.com/WasmEdge/WasmEdge"
SRC_URI="https://github.com/WasmEdge/WasmEdge/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

# GitHub archives extract to the repo name as-is (capital W).
S="${WORKDIR}/WasmEdge-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="
	dev-libs/spdlog
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=OFF
		-DWASMEDGE_BUILD_TESTS=OFF
		-DWASMEDGE_USE_LLVM=OFF
	)
	cmake_src_configure
}
