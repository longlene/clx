# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python SDK for the boxd cloud VM platform"
HOMEPAGE="
	https://boxd.sh/
	https://github.com/boxd-sh/sdk/
	https://github.com/boxd-sh/sdk/issues/
	https://pypi.org/project/boxd/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# extra not offered: dev: dev-only or author-omitted

RDEPEND="
	>=dev-python/grpcio-1.80[${PYTHON_USEDEP}]
	>=dev-python/protobuf-6.31.1[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.12[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
"
