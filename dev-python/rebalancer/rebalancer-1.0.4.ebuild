# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=scikit-build-core
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="C++ solver library for balanced assignment optimization"
HOMEPAGE="
	https://github.com/facebook/rebalancer
"
SRC_URI="https://github.com/facebook/rebalancer/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="highs"
RESTRICT="test"

RDEPEND="
	${PYTHON_DEPS}
	dev-libs/boost
	dev-cpp/fbthrift
	dev-cpp/folly
	dev-libs/libfmt
	dev-cpp/glog
	dev-python/nanobind[${PYTHON_USEDEP}]
	dev-python/scikit-build-core[${PYTHON_USEDEP}]
	dev-python/setuptools[${PYTHON_USEDEP}]
	highs? ( sci-mathematics/highs )
"
# cmake must stay <4: 4.x removed FindBoost (CMP0167) and the project's
# module-mode find_package(Boost)/FBThrift scripts need it (pyproject pins
# cmake>=3.31,<4). No 3.x ebuild in the tree yet (clx has 4.2.1 only).
BDEPEND="
	${RDEPEND}
	dev-build/ninja
	dev-python/cmake
"

python_prepare() {
	distutils-r1_python_prepare
	# nanobind's CMake config lives in its site-packages dir.
	export CMAKE_PREFIX_PATH="$(python_get_sitedir)/nanobind/cmake:$(python_get_sitedir):${CMAKE_PREFIX_PATH}"
	# The wheel path doesn't need the test/bench/example executables.
	export CMAKE_ARGS="-DBUILD_TESTS=OFF -DEXAMPLES=OFF -DBENCHMARKS=OFF -DUSE_HIGHS=$(usex highs)"
}
