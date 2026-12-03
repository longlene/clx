# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="An integration package connecting DeepSeek and LangChain"
HOMEPAGE="https://github.com/langchain-ai/langchain/releases?q=%22langchain-deepseek%22"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	<sci-ml/langchain-core-2.0.0[${PYTHON_USEDEP}]
	<sci-ml/langchain-openai-2.0.0[${PYTHON_USEDEP}]
	>=sci-ml/langchain-core-1.4.7[${PYTHON_USEDEP}]
	>=sci-ml/langchain-openai-1.3.1[${PYTHON_USEDEP}]
"

RESTRICT="test"
