# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# this slim distutils-r1 has no uv_build key; standalone runs the backend as-is
DISTUTILS_USE_PEP517=standalone
DISTUTILS_UPSTREAM_PEP517=standalone
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Generate Python and TypeScript SDKs from an OpenAPI spec and a config"
HOMEPAGE="
	https://github.com/isaacus-dev/pristine-sdk
	https://pypi.org/project/pristine-sdk/
"
SRC_URI="https://github.com/isaacus-dev/pristine-sdk/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MITNC-1.0 Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/jinja2[${PYTHON_USEDEP}]
	dev-python/msgspec[${PYTHON_USEDEP}]
	dev-python/orjson[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
"
BDEPEND="
	test? (
		dev-python/coverage[${PYTHON_USEDEP}]
	)
"

distutils_enable_tests pytest

python_install_all() {
	distutils-r1_python_install_all
	dodoc LICENSE
}
