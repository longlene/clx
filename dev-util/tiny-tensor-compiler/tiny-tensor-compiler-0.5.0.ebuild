# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="Compiler for tensor computations on GPUs via OpenCL, Level Zero, and SYCL"
HOMEPAGE="https://github.com/intel/tiny-tensor-compiler https://intel.github.io/tiny-tensor-compiler/"
SRC_URI="https://github.com/intel/tiny-tensor-compiler/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+levelzero +opencl sycl test"
# SYCL support forces the Level Zero and OpenCL runtimes on
REQUIRED_USE="sycl? ( levelzero opencl )"
RESTRICT="!test? ( test )"

DEPEND="
	levelzero? ( dev-libs/level-zero:= )
	opencl? ( virtual/opencl )
	sycl? ( llvm-core/dpcpp )
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-util/re2c
	>=sys-devel/bison-3.8.2
	test? (
		dev-python/lit
		dev-util/spirv-tools
	)
"

src_configure() {
	local mycmakeargs=(
		-DBUILD_SYCL=$(usex sycl)
		-DBUILD_LEVEL_ZERO=$(usex levelzero)
		-DBUILD_OPENCL=$(usex opencl)
		-DBUILD_TESTING=$(usex test)
	)
	use test && mycmakeargs+=( -DBUILD_DOUBLE_PRECISION_TESTS=ON )
	# the SYCL runtime back-end needs a compiler with -fsycl support
	if use sycl; then
		export CC=icx CXX=icpx
		# modern clang/icx dropped -mabm (implied by other CPU features)
		filter-flags -mabm
		filter-flags -mno-cldemote -mno-kl -mno-widekl
	fi
	cmake_src_configure
}
