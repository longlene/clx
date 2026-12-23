# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="4032abdce0a9219872e62f6863e30f98b6a952c4"

DESCRIPTION="Header-only C++26 data-parallel (std::simd) library"
HOMEPAGE="https://github.com/intel/xvec"
SRC_URI="https://github.com/intel/xvec/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}/xvec-${COMMIT}"

LICENSE="Apache-2.0-with-LLVM-exceptions"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RESTRICT="test" # upstream CI drivers (smoke/docs workflows), no in-tree test runner

src_install() {
	insinto /usr/include
	doins -r include/xvec
	einstalldocs
}
