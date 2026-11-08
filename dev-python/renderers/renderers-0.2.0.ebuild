# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Chat template renderers — deterministic message-to-token conversion for LLM training"
HOMEPAGE="https://pypi.org/project/renderers/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/openai-1.108.1[${PYTHON_USEDEP}]
	>=dev-python/openai-harmony-0.0.4[${PYTHON_USEDEP}]
	dev-python/jinja2[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/tiktoken[${PYTHON_USEDEP}]
"

# upstream deps with no ebuild yet: prime-pydantic-config

RESTRICT="test"
