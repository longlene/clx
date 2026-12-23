# Copyright 2021-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="High performance routing engine for OpenStreetMap data"
HOMEPAGE="https://project-osrm.org"
SRC_URI="https://github.com/Project-OSRM/osrm-backend/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="lua"

RDEPEND="
	dev-libs/boost:=
	dev-cpp/tbb:=
	dev-libs/expat
	app-arch/bzip2
	virtual/zlib
	lua? ( dev-lang/lua:= )
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	# boost_system has been header-only since Boost 1.69; its config-mode
	# component file does not exist anymore.
	sed -i '/^set(BOOST_COMPONENTS/ s/ system / /' CMakeLists.txt || die
	# boost/filesystem/convenience.hpp is long gone from modern Boost; its
	# contents live in path.hpp.
	sed -i 's|#include <boost/filesystem/convenience.hpp>|#include <boost/filesystem/path.hpp>|' \
		include/util/lua_util.hpp || die
	# Boost >= 1.85 flattened boost/geometry/multi/* into geometries/
	sed -i 's|<boost/geometry/multi/geometries/|<boost/geometry/geometries/|' \
		src/engine/plugins/tile.cpp || die
	# boost::asio::deadline_timer was removed in Boost 1.87; port the
	# keepalive timer to steady_timer.
	sed -i \
		-e 's|boost::asio::deadline_timer timer;|boost::asio::steady_timer timer;|' \
		include/server/connection.hpp || die
	sed -i -e 's|expires_from_now(boost::posix_time::|expires_after(std::chrono::|g' \
		src/server/connection.cpp || die
	# boost::asio's deprecated resolver::query API is gone in Boost 1.91;
	# resolve(address, service) is the modern equivalent.
	sed -i -e '/tcp::resolver::query query(address, port_string);/d' \
		-e 's|\*resolver.resolve(query)|*resolver.resolve(address, port_string).begin()|' \
		include/server/server.hpp || die
	# install() destinations hardcode lib/; honour the eclass-provided
	# CMAKE_INSTALL_LIBDIR so multilib-strict stays happy.
	sed -i '/^install(TARGETS/ s|DESTINATION lib)|DESTINATION ${CMAKE_INSTALL_LIBDIR})|' \
		-e 's|DESTINATION ${PKGCONFIG_LIBRARY_DIR}/pkgconfig|DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig|' \
		CMakeLists.txt || die
	# CMake 4 removed pre-3.5 policy compatibility
	sed -i -e 's/cmake_policy(SET CMP0048 OLD)/cmake_policy(SET CMP0048 NEW)/' \
		CMakeLists.txt || die
	cmake_src_prepare
}

src_configure() {
	# GCC 13+ no longer drags <cstdint> into every TU; osrm headers use
	# std::int32_t without including it.
	export CXXFLAGS="${CXXFLAGS} -include cstdint -include vector -include chrono"
	export CXXFLAGS="${CXXFLAGS} -Wno-error=unused-result -Wno-error=template-body"
	export CXXFLAGS="${CXXFLAGS} -Wno-error=maybe-uninitialized"
	local mycmakeargs=(
		-DENABLE_LUA=$(usex lua)
		-DENABLE_TESTS=OFF
		-DENABLE_WERROR=OFF
	)
	cmake_src_configure
}
