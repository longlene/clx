# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_PN="${PN/langgraph-/}"

DESCRIPTION="SDK for interacting with LangGraph API"
HOMEPAGE="
	https://pypi.org/project/langgraph-sdk/
	https://github.com/langchain-ai/langgraph/
"
SRC_URI="https://github.com/langchain-ai/langgraph/archive/refs/tags/${MY_PN}==${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
S="${WORKDIR}"/${P}/libs/${MY_PN}-py
KEYWORDS="~amd64 ~arm64"

# langchain-core, langchain-protocol and websockets are required by the
# 0.4.x client; upstream caps langchain-core at <2, which is dropped because it
# only pins against a release older than this tree carries.
RDEPEND="
	>=dev-python/httpx-0.25.2[${PYTHON_USEDEP}]
	>=dev-python/orjson-3.10.1[${PYTHON_USEDEP}]
	>=sci-ml/langchain-core-1.4.0[${PYTHON_USEDEP}]
	>=sci-ml/langchain-protocol-0.0.15[${PYTHON_USEDEP}]
	>=dev-python/websockets-14[${PYTHON_USEDEP}]
"
#BDEPEND="
#	test? (
#	)
#"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
