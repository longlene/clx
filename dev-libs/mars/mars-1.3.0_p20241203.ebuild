# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic vcs-snapshot

EGIT_COMMIT="db98964cbc992c1191e4d993619adad72452fcdc"

DESCRIPTION="Mars is a cross-platform network component developed by WeChat"
HOMEPAGE="https://github.com/Tencent/mars"
SRC_URI="https://github.com/Tencent/mars/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"

# Upstream is MIT with bundled BSD-3/other-licensed third-party snippets.
LICENSE="MIT BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"
DEPEND="dev-libs/openssl"
RDEPEND="${DEPEND}"

CMAKE_USE_DIR="${S}/mars"

src_prepare() {
	default
	# The bundled openssl/include is an Apple/Android shim whose
	# opensslconf.h #errors on Linux ("unsupported platform"); use
	# dev-libs/openssl's headers instead.
	find . -name CMakeLists.txt -exec sed -i -e "\|^include_directories(.*openssl/include)|d" -e "\|include_directories(SYSTEM .*openssl/include)|d" {} + || die
	find . -name "*.h" -exec sed -i -e 's|#include "mars/openssl/include/openssl/\([a-z_]*\.h\)"|#include <openssl/\1>|g' -e 's|#include "openssl/\([a-z_]*\.h\)"|#include <openssl/\1>|g' {} + || die
	sed -i "s#\${CMAKE_SYSTEM_NAME}.out#$(get_libdir)#" mars/*/CMakeLists.txt
	cmake_src_prepare
}

src_configure() {
	# ~50 headers use uintN_t without including <cstdint> (gcc 13+ dropped
	# the transitive include); force it in globally rather than patching
	# each one. The shared libs use OpenSSL only for MD5/RAND, and the
	# CMake link lines are assembled from file(GLOB) lists, so add crypto
	# via LDFLAGS.
	append-cxxflags -include cstdint
	append-ldflags -lcrypto
	cmake_src_configure
}

src_install() {
	# Static-only build (upstream Linux CMake lists no SHARED targets);
	# the library dir names are app baseevent boost boot comm sdt stn xlog
	# ("log" is the old name of xlog and has no directory).
	local dir
	for dir in app baseevent boost boot comm sdt stn xlog; do
		insinto /usr/include/mars/${dir}
		doins mars/${dir}/*.h
	done
	# Sub-headers are included as e.g. "comm/xlogger/xlogger.h".
	for dir in $(find mars -mindepth 2 -maxdepth 3 -type d ! -path "mars/openssl*" ! -path "mars/boost*"); do
		if compgen -G "${dir}/*.h" >/dev/null; then
			insinto "/usr/include/mars/${dir#mars/}"
			doins "${dir}"/*.h
		fi
	done
	# The bundled zstd must not ship under its own name — it would shadow
	# the system app-arch/zstd for anything linking -lzstd.
	local lib
	for lib in mars_build/*/*.a; do
		case "${lib##*/}" in
			libzstd.a) continue ;;
		esac
		insinto /usr/$(get_libdir)/mars
		doins "${lib}"
	done
	einstalldocs
}
