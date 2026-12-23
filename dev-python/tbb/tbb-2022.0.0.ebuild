# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1

DESCRIPTION="Python API for oneTBB"
HOMEPAGE="
	https://pypi.org/project/tbb/
	https://github.com/oneapi-src/oneTBB
"
SRC_URI="https://github.com/oneapi-src/oneTBB/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}"/oneTBB-${PV}/python

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-cpp/tbb
"
BDEPEND="
	dev-lang/swig
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	default
	# -lirml is linked by setup.py but libirml is not part of the source
	# release (only Intel's binary archives ship it); the python API does
	# not need it.
	patch -p1 -f < "${FILESDIR}/${PN}-2022.0.0-no-irml.patch" || die
}
