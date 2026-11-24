# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pdm-backend
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python SDK for the LM Studio local model server"
HOMEPAGE="
	https://lmstudio.ai/docs/sdk/
	https://github.com/lmstudio-ai/lmstudio-sdk-python
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream asks for msgspec>=0.18.6, and >=0.19.0 on python>=3.13.
RDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/anyio-4.8.0[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.27.2[${PYTHON_USEDEP}]
		>=dev-python/httpx-ws-0.7.0[${PYTHON_USEDEP}]
		>=dev-python/msgspec-0.19.0[${PYTHON_USEDEP}]
		dev-python/typing-extensions[${PYTHON_USEDEP}]
	')
"

# tests/README.md: the suite needs the LM Studio desktop app running locally
# with its API server on port 1234 and several named models already loaded, so
# nothing here can run from an ebuild.
RESTRICT="test"
