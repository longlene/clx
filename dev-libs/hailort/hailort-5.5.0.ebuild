# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Third party dependencies upstream pulls in through CMake's FetchContent.
# Portage has no network in the src_* phases, so they are fetched here and put
# in hailort/external/<name>-src, which is where HAILO_OFFLINE_COMPILATION
# (FETCHCONTENT_FULLY_DISCONNECTED) expects pre-populated sources.
# Versions are the ones pinned in hailort/cmake/external/*.cmake; upstream tests
# against exactly those and none of them get installed, so they stay bundled
# (nlohmann-json, tl-expected, readerwriterqueue and minja are not in the tree
# at all). Eigen is the exception: it is packaged and linked from the system.
PROTOBUF_PV=21.12
SPDLOG_PV=1.14.1
RWQ_PV=1.0.3 # readerwriterqueue
XXHASH_PV=0.8.2
TL_EXPECTED_PV=1.3.1
JSON_PV=3.11.3
CLI11_COMMIT=242adfdb23957d30e3e56831e474020d0ac6c86c # v2.2.0-hailo fork
DOTWRITER_COMMIT=e5fa8f281adca10dd342b1d32e981499b8681daf # Hailo fork of DotWriter
MINJA_COMMIT=58568621432715b0ed38efd16238b0e7ff36c3ba

inherit cmake

DESCRIPTION="Runtime library, C++ API and CLI for Hailo AI accelerators"
HOMEPAGE="https://github.com/hailo-ai/hailort"
SRC_URI="
	https://github.com/hailo-ai/hailort/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/protocolbuffers/protobuf/archive/refs/tags/v${PROTOBUF_PV}.tar.gz -> protobuf-${PROTOBUF_PV}.tar.gz
	https://github.com/gabime/spdlog/archive/v${SPDLOG_PV}.tar.gz -> spdlog-${SPDLOG_PV}.tar.gz
	https://github.com/cameron314/readerwriterqueue/archive/v${RWQ_PV}.tar.gz -> readerwriterqueue-${RWQ_PV}.tar.gz
	https://github.com/Cyan4973/xxHash/archive/v${XXHASH_PV}.tar.gz -> xxHash-${XXHASH_PV}.tar.gz
	https://github.com/TartanLlama/expected/archive/v${TL_EXPECTED_PV}.tar.gz -> tl-expected-${TL_EXPECTED_PV}.tar.gz
	https://github.com/hailo-ai/CLI11/archive/${CLI11_COMMIT}.tar.gz -> CLI11-${CLI11_COMMIT}.tar.gz
	https://github.com/nlohmann/json/archive/v${JSON_PV}.tar.gz -> nlohmann-json-${JSON_PV}.tar.gz
	https://github.com/hailo-ai/DotWriter/archive/${DOTWRITER_COMMIT}.tar.gz -> DotWriter-${DOTWRITER_COMMIT}.tar.gz
	https://github.com/google/minja/archive/${MINJA_COMMIT}.tar.gz -> minja-${MINJA_COMMIT}.tar.gz
"

# MIT: hailort itself, spdlog, nlohmann-json, minja, dotwriter, stb
# BSD: protobuf, CLI11 (BSD-3)  BSD-2: xxHash, readerwriterqueue
# CC0-1.0: tl-expected
LICENSE="MIT BSD BSD-2 CC0-1.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="gstreamer"

RDEPEND="
	gstreamer? (
		media-libs/gstreamer:1.0
		media-libs/gst-plugins-base:1.0
	)
"
DEPEND="
	${RDEPEND}
	dev-cpp/eigen
"
BDEPEND="virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}/${PN}-5.4.0-build-system-fixes.patch"
)

src_prepare() {
	cmake_src_prepare

	# Feed the pinned third party sources to FetchContent (see above).
	mkdir -p "${S}/hailort/external" || die
	local unpacked dest
	for unpacked in \
		"protobuf-${PROTOBUF_PV}:protobuf" \
		"spdlog-${SPDLOG_PV}:spdlog" \
		"readerwriterqueue-${RWQ_PV}:readerwriterqueue" \
		"xxHash-${XXHASH_PV}:xxhash" \
		"expected-${TL_EXPECTED_PV}:tl-expected" \
		"CLI11-${CLI11_COMMIT}:cli11" \
		"json-${JSON_PV}:json" \
		"DotWriter-${DOTWRITER_COMMIT}:dotwriter" \
		"minja-${MINJA_COMMIT}:minja" \
		; do
		dest="${S}/hailort/external/${unpacked##*:}-src"
		mv "${WORKDIR}/${unpacked%%:*}" "${dest}" || die "moving ${unpacked%%:*} to ${dest} failed"
	done
}

src_configure() {
	local mycmakeargs=(
		# cmake_minimum_required(VERSION 3.5) everywhere; CMake 4 needs a nudge
		-DCMAKE_POLICY_VERSION_MINIMUM=3.5
		# The vendored xxhash declares option(BUILD_SHARED_LIBS ON), which leaks out
		# of its directory: without this the protobuf helpers and spdlog are built as
		# shared libraries that no install() rule covers, so libhailort ends up with
		# unresolved sonames. Only libhailort/libhailopp are shared on their own.
		-DBUILD_SHARED_LIBS=OFF
		-DHAILO_OFFLINE_COMPILATION=ON
		-DHAILO_BUILD_EMULATOR=OFF
		-DHAILO_BUILD_UT=OFF
		-DHAILO_INTERNAL_BUILD=OFF
		-DHAILO_BUILD_TOOLS=OFF
		-DHAILO_BUILD_GSTREAMER=$(usex gstreamer)
		-DHAILO_BUILD_EXAMPLES=OFF
		-DHAILO_SUPPORT_PACKAGING=OFF
		-DHAILO_BUILD_DOC=OFF
		-DHAILO_BUILD_HX18=OFF
		-DHAILO_BUILD_HAILORT_SERVER=OFF
		-DHAILO_BUILD_GENAI_SERVER=OFF
		-DENABLE_PERFETTO=OFF
		# No usb USE flag: HAILO_BUILD_USB=ON dies at configure because
		# hailort/libhailort/src/CMakeLists.txt includes
		# ${CMAKE_SOURCE_DIR}/cmake/usb_fw_version.cmake, which is not in the
		# repository at v5.4.0 nor on master (only common_compiler_options.cmake,
		# execute_cmake.cmake and external/ are shipped). Revisit on a bump.
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	dodoc README.md hailort/LICENSE-3RD-PARTY.md
}
