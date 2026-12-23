# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# pyproject declares a custom backend (_custom_build wrapping setuptools);
# teach distutils-r1 to treat it as standalone
DISTUTILS_USE_PEP517=standalone
DISTUTILS_UPSTREAM_PEP517=standalone
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Python bindings for the Cap'n Proto serialization/RPC system"
HOMEPAGE="
	https://github.com/capnproto/pycapnp
	https://capnproto.org
"
SRC_URI="https://github.com/capnproto/pycapnp/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="dev-libs/capnproto:="
RDEPEND="
	${DEPEND}
"
BDEPEND="
	dev-python/cython[${PYTHON_USEDEP}]
	dev-python/pkgconfig[${PYTHON_USEDEP}]
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
		dev-python/pytest-asyncio[${PYTHON_USEDEP}]
	)
"

# pyproject sets pytest asyncio_mode=auto; load the plugin explicitly
EPYTEST_PLUGINS=( +pytest_asyncio )

python_test() {
	epytest
}
