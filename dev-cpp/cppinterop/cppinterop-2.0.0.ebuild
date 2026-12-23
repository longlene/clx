# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LLVM_COMPAT=( 23 )
inherit cmake llvm-r2

DESCRIPTION="Clang-based C++ interpreter and interoperability library"
HOMEPAGE="https://github.com/compiler-research/CppInterOp"
SRC_URI="https://github.com/compiler-research/CppInterOp/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/CppInterOp-${PV}"

LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="-* ~amd64"

IUSE="test"
RESTRICT="!test? ( test )"

# llvm-r2's [${LLVM_USEDEP}] atoms need llvm_slot_NN use.flag records in
# /var/db/pkg for clang/llvm, which this box's installs lack; depend on the
# slots directly instead.
RDEPEND="
	llvm-core/clang:23
	llvm-core/llvm:23
"
DEPEND="${RDEPEND}"
# upstream tests need gtest 1.14+ which is not in any configured repo;
# test phase stays restricted off (no BDEPEND).

PATCHES=( "${FILESDIR}/${P}-llvm-libs-only-dylibs.patch" )

src_configure() {
	# Upstream builds with RTTI off (as LLVM does); the installed LLVM
	# packages on this box follow the same convention.
	# The distro LLVM ships dylibs only (no component .a); upstream's
	# DISABLE_LLVM_LINK_LLVM_DYLIB link list wants static clang libraries
	# that do not exist here. Route the clang deps to the aggregates.
	local mycmakeargs=(
		-DCPPINTEROP_USE_REPL=ON
		-DCPPINTEROP_ENABLE_TESTING=$(usex test)
		-DCPPINTEROP_ENABLE_CLAD=OFF
		-DCMAKE_DISABLE_FIND_PACKAGE_ClangTidy=ON
		-DCMAKE_PREFIX_PATH="$(get_llvm_prefix)"
		-DCLANG_LINK_CLANG_DYLIB=ON
	)
	cmake_src_configure
}
