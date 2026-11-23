# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Alibaba Cloud Dypnsapi (20170525) SDK Library for Python"
HOMEPAGE="https://pypi.org/project/alibabacloud-dypnsapi20170525/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/alibabacloud-endpoint-util-0.0.4[${PYTHON_USEDEP}]
	>=dev-python/alibabacloud-openapi-util-0.2.2[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-openapi-util-1.0.0[${PYTHON_USEDEP}]
	>=dev-python/alibabacloud-tea-openapi-0.3.16[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-tea-openapi-1.0.0[${PYTHON_USEDEP}]
	>=dev-python/alibabacloud-tea-util-0.3.13[${PYTHON_USEDEP}]
	<dev-python/alibabacloud-tea-util-1.0.0[${PYTHON_USEDEP}]
"

# The generated API client tests call live Alibaba Cloud endpoints.
RESTRICT="test"
