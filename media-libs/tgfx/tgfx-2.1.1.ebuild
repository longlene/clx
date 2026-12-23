# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

# pinned third_party revisions from upstream DEPS (v2.1.1)
REV_vendor_tools=c4c45c2914d15cf48bbdbd9698c79066a3f9f33f
REV_pathkit=1fce60d56f9c08d25d3868b5006dd2c9b52e9201
REV_skcms=2d0ea94be31ed31438c3c7a57752a601ba83ff2c
REV_zlib=51b7f2abdade71cd9bb0e7a373ef2610ec6f9daf
REV_libpng=872555f4ba910252783af1507f9e7fe1653be252
REV_libwebp=233960a0ad8c640acd458a6966dea09e12c1325a
REV_libjpeg_turbo=0a9b9721782d3a60a5c16c8c9a7abf3d4b1ecd42
REV_freetype=42608f77f20749dd6ddc9e0536788eaad70ea4b5
REV_harfbuzz=f1f2be776bcd994fa9262622e1a7098a066e5cf7
REV_json=fec56a1a16c6e1c1b1f4e116a20e79398282626c
REV_libexpat=88b3ed553d8ad335559254863a33360d55b9f1d6
REV_flatbuffers=1c514626e83c20fffa8557e75641848e1e15cd5e
REV_concurrentqueue=6dd38b8a1dbaa7863aa907045f32308a56a6ff5d
REV_highway=a523516d35e22a4ba8e2e70a319062cb87352de6
REV_digestpp=9a1afa1459fa71ab544775f1b1c0a6298978d9fd
REV_lz4=cacca37747572717ceb1f156eb9840644205ca4f
REV_googletest=6910c9d9165801d8827d628cb72eb7ea9dd538c5

DESCRIPTION="Lightweight 2D graphics rendering library"
HOMEPAGE="https://github.com/Tencent/tgfx"
SRC_URI="
	https://github.com/Tencent/tgfx/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/libpag/vendor_tools/archive/${REV_vendor_tools}.tar.gz -> ${PN}-vendor_tools.tar.gz
	https://github.com/libpag/pathkit/archive/${REV_pathkit}.tar.gz -> ${PN}-pathkit.tar.gz
	https://github.com/libpag/skcms/archive/${REV_skcms}.tar.gz -> ${PN}-skcms.tar.gz
	https://github.com/madler/zlib/archive/${REV_zlib}.tar.gz -> ${PN}-zlib.tar.gz
	https://github.com/glennrp/libpng/archive/${REV_libpng}.tar.gz -> ${PN}-libpng.tar.gz
	https://github.com/webmproject/libwebp/archive/${REV_libwebp}.tar.gz -> ${PN}-libwebp.tar.gz
	https://github.com/libjpeg-turbo/libjpeg-turbo/archive/${REV_libjpeg_turbo}.tar.gz -> ${PN}-libjpeg-turbo.tar.gz
	https://github.com/freetype/freetype/archive/${REV_freetype}.tar.gz -> ${PN}-freetype.tar.gz
	https://github.com/harfbuzz/harfbuzz/archive/${REV_harfbuzz}.tar.gz -> ${PN}-harfbuzz.tar.gz
	https://github.com/nlohmann/json/archive/${REV_json}.tar.gz -> ${PN}-json.tar.gz
	https://github.com/libexpat/libexpat/archive/${REV_libexpat}.tar.gz -> ${PN}-libexpat.tar.gz
	https://github.com/google/flatbuffers/archive/${REV_flatbuffers}.tar.gz -> ${PN}-flatbuffers.tar.gz
	https://github.com/cameron314/concurrentqueue/archive/${REV_concurrentqueue}.tar.gz -> ${PN}-concurrentqueue.tar.gz
	https://github.com/google/highway/archive/${REV_highway}.tar.gz -> ${PN}-highway.tar.gz
	https://github.com/kerukuro/digestpp/archive/${REV_digestpp}.tar.gz -> ${PN}-digestpp.tar.gz
	https://github.com/lz4/lz4/archive/${REV_lz4}.tar.gz -> ${PN}-lz4.tar.gz
	https://github.com/google/googletest/archive/${REV_googletest}.tar.gz -> ${PN}-googletest.tar.gz
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

BDEPEND="net-libs/nodejs"

src_unpack() {
	unpack "${P}".gh.tar.gz
	mkdir -p "${S}/third_party" || die
	local prefix dest
	for prefix in vendor_tools pathkit skcms zlib libpng libwebp \
	              libjpeg-turbo freetype harfbuzz json libexpat \
	              flatbuffers concurrentqueue highway digestpp lz4 \
	              googletest; do
		dest=${prefix}
		[[ ${prefix} == libexpat ]] && dest=expat
		unpack "${PN}-${prefix}.tar.gz"
		mv "${WORKDIR}/${prefix}"-* "${S}/third_party/${dest}" || die
	done
}

src_prepare() {
	cmake_src_prepare
	# GCC-13+ requires explicit <cstdint> where fixed-width integers are
	# used; insert it in every tgfx header that lacks it (126 files).
	local f
	while IFS= read -r f; do
		grep -q '#include <cstdint>' "${f}" && continue
		sed -i '0,/#pragma once/s//#pragma once\n\n#include <cstdint>/' "${f}" || die
	done < <(grep -rlE '\b(uint8_t|int32_t|uint32_t|int64_t|uint64_t)\b' \
		include src --include='*.h' 2>/dev/null)
}

src_configure() {
	local mycmakeargs=(
		-DTGFX_BUILD_TESTS=OFF
	)
	# The main CMakeLists expects third_party/out from the depot_tools style
	# vendor build (see DEPS); node drives per-library cmake over the
	# pinned third_party sources unpacked above.
	local vendor_arch=x64
	use arm64 && vendor_arch=arm64
	node "${S}/build_vendor" -s "${S}" -p linux -a "${vendor_arch}" \
		-o "${S}/third_party/out" || die "vendor build failed"
	cmake_src_configure
}

src_install() {
	# Upstream ships no install() rules (static prebuilts only); the
	# vendored libs are merged into tgfx.a by merge_libraries_into().
	dolib.a "${BUILD_DIR}/tgfx.a"
	if [ -e "${BUILD_DIR}/tgfx-drawers.a" ]; then
		dolib.a "${BUILD_DIR}/tgfx-drawers.a"
	fi
	einstalldocs README.md
	dodoc LICENSE.txt
	insinto /usr/include
	doins -r include/tgfx
}
