# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="The official Python library for the cerebras API"
HOMEPAGE="
	https://github.com/Cerebras/cerebras-cloud-sdk-python/
	https://pypi.org/project/cerebras-cloud-sdk/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream spells the HTTP/2 support as httpx2[http2]; ::gentoo's httpx2 has no
# such USE flag, so the library it names, h2, is required directly.
# ::gentoo carries httpx-aiohttp without the httpx2 USE flag upstream names,
# so httpx2 itself is named next to it.
IUSE="aiohttp"

RDEPEND="
	dev-python/anyio[${PYTHON_USEDEP}]
	dev-python/distro[${PYTHON_USEDEP}]
	>=dev-python/h2-4.0[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/sniffio[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
	aiohttp? (
		dev-python/aiohttp[${PYTHON_USEDEP}]
		dev-python/httpx-aiohttp[${PYTHON_USEDEP}]
		dev-python/httpx2[${PYTHON_USEDEP}]
	)
"
