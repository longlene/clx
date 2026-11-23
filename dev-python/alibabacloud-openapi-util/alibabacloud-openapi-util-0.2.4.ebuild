# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="OpenAPI request helpers for the Alibaba Cloud SDK clients"
HOMEPAGE="https://pypi.org/project/alibabacloud-openapi-util/"

# PKG-INFO declares Apache License 2.0; the sdist ships no license text.
LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/alibabacloud-tea-util-0.3.13[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-tea-util-1.0.0[${PYTHON_USEDEP}]
	>=dev-python/cryptography-3.0.0[${PYTHON_USEDEP}]
"
