# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )
# llvmlite pins exactly one LLVM major: ffi/CMakeLists.txt sets
# LLVMLITE_SUPPORTED_LLVM_VERSION_DEFAULT=22
LLVM_COMPAT=( 22 )

inherit distutils-r1 llvm-r2 pypi

DESCRIPTION="Compiler machinery written on top of LLVM for Python code"
HOMEPAGE="
	https://llvmlite.org/
	https://github.com/numba/llvmlite
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="llvm-core/llvm:${LLVM_SLOT}="
RDEPEND="
	${DEPEND}
	dev-python/numpy[${PYTHON_USEDEP}]
"
BDEPEND="
	>=dev-build/cmake-3.20
	${DEPEND}
	>=dev-python/setuptools-64[${PYTHON_USEDEP}]
"

src_compile() {
	# ffi/build.py is invoked by setup.py's build_ext and drives cmake;
	# point it at the LLVM slot selected by llvm-r2.
	#
	# LLVMLITE_SHARED=ON links libllvmlite against libLLVM.so instead of the
	# per-target static component libraries: llvm-core/llvm here is built with a
	# trimmed LLVM_TARGETS set, so -lLLVMMipsAsmParser & friends do not exist and
	# the default static linkage fails in ld.
	local llvm_dir llvm_libdir
	# llvm-r2's pkg_setup exports LLVM_ROOT for the selected slot
	local llvm_config="${LLVM_ROOT}/bin/llvm-config"
	llvm_dir="$("${llvm_config}" --cmakedir)" || die
	llvm_libdir="$("${llvm_config}" --libdir)" || die

	export LLVMLITE_SHARED=1
	export CMAKE_ARGS="-DLLVM_DIR=${llvm_dir} -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_RPATH=${llvm_libdir}"

	distutils-r1_src_compile
}

# the suite runs a full LLVM/JIT codegen battery and needs the just built
# libllvmlite plus a reference llvm-tooling environment
RESTRICT="test"
