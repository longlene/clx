# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Alibaba Cloud openapi SDK Library for Python"
HOMEPAGE="https://pypi.org/project/alibabacloud-tea-openapi/"

# PKG-INFO declares Apache License 2.0; the sdist ships no license text.
LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# setup.py caps cryptography per Python version (3.0.0 <= c < 51.0.0 on >=3.9);
# the lower bound is kept, the upper one is dropped as elsewhere in the tree.
RDEPEND="
	>=dev-python/alibabacloud-credentials-1.0.2[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-credentials-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/alibabacloud-gateway-spi-0.0.2[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-gateway-spi-1.0.0[${PYTHON_USEDEP}]
	>=dev-python/alibabacloud-tea-util-0.3.13[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-tea-util-1.0.0[${PYTHON_USEDEP}]
	>=dev-python/darabonba-core-1.0.10[${PYTHON_USEDEP}]
	<dev-python/darabonba-core-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/cryptography-3.0.0[${PYTHON_USEDEP}]
"
