# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( 23 )
inherit cmake flag-o-matic git-r3 llvm-r2

DESCRIPTION="Native Clojure dialect with seamless C++ interop"
HOMEPAGE="https://jank-lang.org/ https://github.com/jank-lang/jank"
EGIT_REPO_URI="https://github.com/jank-lang/jank.git"
# master @ 2026-10-23; jank has no release tags worth using (only "latest",
# "clojure-2022"), so this is pinned to a commit instead.
EGIT_COMMIT="16bb8becb57b1e2cfbc62a686168cc8926e13a93"
# The build needs all of the vendored dependencies except doctest and the
# Clojure test suite, both of which are only used by jank_test=ON.
EGIT_SUBMODULES=(
	'compiler+runtime/third-party/bdwgc'
	'compiler+runtime/third-party/boost-multiprecision'
	'compiler+runtime/third-party/boost-preprocessor'
	'compiler+runtime/third-party/boost-process'
	'compiler+runtime/third-party/cppinterop'
	'compiler+runtime/third-party/cpptrace'
	'compiler+runtime/third-party/folly'
	'compiler+runtime/third-party/immer'
	'compiler+runtime/third-party/isocline'
	'compiler+runtime/third-party/json'
	'compiler+runtime/third-party/stduuid'
	'compiler+runtime/third-party/zip'
)

# Vendored deps (compiler+runtime/third-party): folly is Apache-2.0, CppInterOp
# is Apache-2.0 with LLVM exceptions, boost-multiprecision/-preprocessor/-process
# and immer are Boost-1.0, bdwgc is its own MIT-ish license, the rest (cpptrace,
# isocline, json, stduuid, zip) are MIT.
LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions Boost-1.0 MIT boehm-gc"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

PATCHES=(
	"${FILESDIR}/${PN}-0_p20261023-jit-memcpy-inline.patch"
)

BDEPEND="
	dev-vcs/git
"
DEPEND="
	dev-libs/boost
	dev-libs/libffi
	virtual/zlib
	$(llvm_gen_dep '
		llvm-core/clang:${LLVM_SLOT}=
		llvm-core/llvm:${LLVM_SLOT}=
	')
"
RDEPEND="
	dev-libs/libffi
	virtual/zlib
	$(llvm_gen_dep '
		llvm-core/clang:${LLVM_SLOT}=
		llvm-core/llvm:${LLVM_SLOT}=
	')
"

# The build system is in compiler+runtime; the rest of the repo is docs,
# examples, lein/lein templates and CI helpers.
CMAKE_USE_DIR="${S}/compiler+runtime"
# phase-1 compiles jank's own Clojure core sources and only looks for them in
# <exe dir>/../src/jank when it recognizes a development build, which it does
# by checking that it sits in compiler+runtime/build (see resource_dir() in
# src/cpp/jank/util/environment_dynamic.cpp).  The default ${CMAKE_USE_DIR}_build
# layout hides them, so keep upstream's build dir name.
BUILD_DIR="${S}/compiler+runtime/build"

src_configure() {
	# Clang is embedded in jank (via CppInterOp) and CMake aborts unless the
	# Clang used to compile jank is the same major version as the Clang being
	# embedded, so pin both to the selected LLVM slot.  The cmake eclass writes
	# its own CMAKE_*_COMPILER into gentoo_toolchain.cmake out of tc-getCC(),
	# which follows CC/CXX, so that is what has to be set here.
	export CC="$(get_llvm_prefix)/bin/clang"
	export CXX="$(get_llvm_prefix)/bin/clang++"
	# GCC-only flags in the user's *FLAGS (e.g. -mabm, --param=...) make clang
	# refuse to even configure, so drop everything clang itself rejects.
	strip-unsupported-flags

	local mycmakeargs=(
		-DCMAKE_PREFIX_PATH="$(get_llvm_prefix)"
		# Use the system Clang/LLVM instead of building one from source.
		-Djank_local_clang=OFF
		-Djank_install_local_clang=OFF
		-Djank_test=OFF
	)
	cmake_src_configure
}
