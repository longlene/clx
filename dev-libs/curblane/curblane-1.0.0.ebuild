# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Safety layer for agent harnesses (prompt-injection, PII, tool gating)"
HOMEPAGE="https://github.com/intel/curblane"
SRC_URI="https://github.com/intel/curblane/archive/refs/tags/curblane-v${PV}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}/curblane-curblane-v${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# cpp-httplib and nlohmann_json are vendored in third_party/ (header-only);
# the only system dependency is pthreads
RESTRICT="test" # unit tests FetchContent a pinned googletest

src_configure() {
	local mycmakeargs=(
		-DCURBLANE_BUILD_SERVER=ON
		-DCURBLANE_BUILD_MODELS=ON
		-DCURBLANE_BUILD_MEMORY=ON
		-DCURBLANE_BUILD_TESTS=OFF
		-DCURBLANE_BUILD_CORE_TESTS=OFF
		-DCURBLANE_BUILD_SERVER_TESTS=OFF
		-DCURBLANE_BUILD_MODELS_TESTS=OFF
	)
	cmake_src_configure
}
