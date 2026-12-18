# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="A collection of modern C++ libraries"
HOMEPAGE="
	https://github.com/alibaba/yalantinglibs
"
SRC_URI="https://github.com/alibaba/yalantinglibs/archive/refs/tags/lts${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-lts${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="rdma ssl uring"

DEPEND="
	rdma? ( sys-cluster/rdma-core )
	ssl? ( dev-libs/openssl )
	uring? ( sys-libs/liburing )
"
RDEPEND="${DEPEND}"

# The flags above only decide whether the matching dependency is installed:
# upstream ships cmake/config.cmake verbatim, so a consumer running
# find_package(yalantinglibs) can still flip YLT_ENABLE_SSL / YLT_ENABLE_IO_URING
# / YLT_ENABLE_IBV in its own configure and then needs that library present.

src_configure() {
	local mycmakeargs=(
		-DYLT_ENABLE_SSL=$(usex ssl)
		-DYLT_ENABLE_IO_URING=$(usex uring)
		# YLT_ENABLE_IBV also makes the exported target link -libverbs, so
		# rdma-core is needed by consumers, not just by this build.
		-DYLT_ENABLE_IBV=$(usex rdma)
		-DBUILD_EXAMPLES=OFF
		-DBUILD_UNIT_TESTS=OFF
		-DGENERATE_BENCHMARK_DATA=OFF
		-DBUILD_BENCHMARK=OFF
		-DENABLE_SANITIZER=OFF
		# Keep ylt's own asio/async_simple/frozen and cinatra/iguana copies, but
		# nested below /usr/include/ylt so they cannot collide with the packaged
		# dev-cpp/{asio,async_simple,iguana,cinatra}. Turning these off instead
		# leaves the installed headers unusable -- ylt/struct_json/json_reader.h
		# includes <iguana/json_reader.hpp> and the coro_* headers include
		# <asio.hpp>/<async_simple/...> -- and pointing them at the packaged
		# iguana does not work either: iguana ships its own iguana/ylt/reflection
		# headers, which clash with ylt's ylt/reflection (redefinition of
		# ylt::reflection::member_t and friends).
		# CMake consumers get the two extra include dirs from the exported
		# yalantinglibsConfig.cmake; hand-written compiles need
		# -I/usr/include/ylt/thirdparty -I/usr/include/ylt/standalone.
		-DINSTALL_THIRDPARTY=ON
		-DINSTALL_INDEPENDENT_THIRDPARTY=OFF
		-DINSTALL_STANDALONE=ON
		-DINSTALL_INDEPENDENT_STANDALONE=OFF
	)
	cmake_src_configure
}
