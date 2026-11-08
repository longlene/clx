# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Temporal.io Python SDK"
HOMEPAGE="https://github.com/temporalio/sdk-python/issues"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	<dev-python/protobuf-8.0.0[${PYTHON_USEDEP}]
	<dev-python/types-protobuf-8.0.0[${PYTHON_USEDEP}]
	<dev-python/typing-extensions-5[${PYTHON_USEDEP}]
	>=dev-python/protobuf-3.20[${PYTHON_USEDEP}]
	>=dev-python/python-dateutil-2.8.2[${PYTHON_USEDEP}]
	>=dev-python/types-protobuf-3.20[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.2.0[${PYTHON_USEDEP}]
"

# upstream deps with no ebuild yet: nexus-rpc

RESTRICT="test"

python_install() {
	distutils-r1_python_install
	# the maturin backend installs LICENSE into site-packages
	rm -f "${ED}$(python_get_sitedir)/LICENSE" || die
}
