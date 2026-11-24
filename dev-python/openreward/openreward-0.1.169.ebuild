# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python SDK for the OpenReward platform"
HOMEPAGE="https://pypi.org/project/openreward/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The upstream metadata gives no repository URL, only the PyPI entry.
#
# Upstream pins sse-starlette exactly at 2.3.6. The tree carries 3.5.0 and
# dev-python/mcp requires >=3.0.0, so an exact pin here would make openreward
# impossible to install next to mcp. Its only use of the package is
# "from sse_starlette import EventSourceResponse" in
# openreward/environments/server.py, which 3.x still exports, so the
# requirement is widened to a lower bound instead.
RDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/aiohttp-3.13.2[${PYTHON_USEDEP}]
		>=dev-python/anthropic-0.69.0[${PYTHON_USEDEP}]
		>=dev-python/click-8.0.0[${PYTHON_USEDEP}]
		>=dev-python/fastapi-0.115.12[${PYTHON_USEDEP}]
		>=dev-python/google-genai-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/openai-1.88.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-api-1.30.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-exporter-otlp-proto-grpc-1.30.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-sdk-1.30.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.11.5[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-6.0[${PYTHON_USEDEP}]
		>=dev-python/sse-starlette-2.3.6[${PYTHON_USEDEP}]
		>=dev-python/structlog-24.1.0[${PYTHON_USEDEP}]
		>=dev-python/tenacity-9.1.2[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.9.0[${PYTHON_USEDEP}]
		>=dev-python/uvicorn-0.34.3[${PYTHON_USEDEP}]
	')
"

# The suite talks to the hosted OpenReward service (graders, sandboxes and
# API keys) rather than exercising the client locally.
RESTRICT="test"
