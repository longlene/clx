# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python SDK for the TypeSafe AI guardrail API"
HOMEPAGE="
	https://docs.typesafe.ai/go/python-changelog/
	https://docs.typesafe.ai/go/python-sdk/
	https://github.com/typesafe-ai/typesafe-sdk-python/
	https://pypi.org/project/typesafe-sdk/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# backports-zstd is named by upstream only below Python 3.14, the versions
# whose standard library has no zstd binding.
# Upstream spells the HTTP/2 support as httpx2[http2]; ::gentoo's httpx2 has no
# such USE flag, so the library it names, h2, is required directly.
IUSE="http2 pil zstd"

RDEPEND="
	>=dev-python/anyio-4.0.0[${PYTHON_USEDEP}]
	>=dev-python/httpx2-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/packaging-24.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.12.0[${PYTHON_USEDEP}]
	>=dev-python/tenacity-9.0.0[${PYTHON_USEDEP}]
	>=dev-python/truststore-0.10.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.13.0[${PYTHON_USEDEP}]
	http2? (
		>=dev-python/h2-4.0[${PYTHON_USEDEP}]
	)
	pil? (
		>=dev-python/pillow-13.0.0[${PYTHON_USEDEP}]
	)
	zstd? (
		$(python_gen_cond_dep '
			>=dev-python/backports-zstd-1.0.0[${PYTHON_USEDEP}]
		' python3_13)
	)
"
