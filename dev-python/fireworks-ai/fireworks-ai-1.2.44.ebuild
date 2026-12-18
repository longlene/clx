# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="The official Python library for the fireworks API"
HOMEPAGE="
	https://github.com/fw-ai-external/python-sdk/
	https://pypi.org/project/fireworks-ai/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# extra not offered: training: needs single-impl sci-ml/datasets
# extra not offered: training-sdk: dev-only or author-omitted

RDEPEND="
	dev-python/aiohttp[${PYTHON_USEDEP}]
	dev-python/anyio[${PYTHON_USEDEP}]
	>=dev-python/certifi-2026.10.19[${PYTHON_USEDEP}]
	dev-python/distro[${PYTHON_USEDEP}]
	>=dev-python/httpx-aiohttp-0.1.9[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/sniffio[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
"
