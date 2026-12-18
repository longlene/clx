# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Framework for building realtime voice AI agents on LiveKit rooms"
HOMEPAGE="
	https://github.com/livekit/agents
	https://pypi.org/project/livekit-agents/
"

S="${WORKDIR}/livekit_agents-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+codecs +images openai silero"

# Only the extras another package in the tree depends on are exposed; upstream
# ships about seventy of them, one per third-party service.  openai pulls
# dev-python/livekit-plugins-openai, which in turn wants codecs and images, so
# those two default to on.
RDEPEND="
	>=dev-python/aiofiles-24[${PYTHON_USEDEP}]
	>=dev-python/aiohttp-3.10[${PYTHON_USEDEP}]
	<dev-python/aiohttp-4[${PYTHON_USEDEP}]
	>=dev-python/av-14.0.0[${PYTHON_USEDEP}]
	>=dev-python/certifi-2025.6.15[${PYTHON_USEDEP}]
	>=dev-python/click-8.1[${PYTHON_USEDEP}]
	<dev-python/click-9[${PYTHON_USEDEP}]
	>=dev-python/colorama-0.4.6[${PYTHON_USEDEP}]
	>=dev-python/docstring-parser-0.16[${PYTHON_USEDEP}]
	dev-python/eval-type-backport[${PYTHON_USEDEP}]
	>=dev-python/httpx2-2.12[${PYTHON_USEDEP}]
	<dev-python/httpx2-3[${PYTHON_USEDEP}]
	~dev-python/json-repair-0.63.5[${PYTHON_USEDEP}]
	~dev-python/livekit-1.2.1[${PYTHON_USEDEP}]
	>=dev-python/livekit-api-1.2.2[${PYTHON_USEDEP}]
	<dev-python/livekit-api-2[${PYTHON_USEDEP}]
	>=dev-python/livekit-blingfire-1.1[${PYTHON_USEDEP}]
	<dev-python/livekit-blingfire-2[${PYTHON_USEDEP}]
	>=dev-python/livekit-local-inference-0.3.0[${PYTHON_USEDEP}]
	<dev-python/livekit-local-inference-0.4[${PYTHON_USEDEP}]
	~dev-python/livekit-protocol-1.1.32[${PYTHON_USEDEP}]
	>=dev-python/nest-asyncio-1.6.0[${PYTHON_USEDEP}]
	>=dev-python/numpy-1.26.0[${PYTHON_USEDEP}]
	>=dev-python/openai-3.19[${PYTHON_USEDEP}]
	<dev-python/openai-4[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-api-1.45[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-api-1.46[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-exporter-otlp-1.45[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-exporter-otlp-1.46[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-sdk-1.45[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-sdk-1.46[${PYTHON_USEDEP}]
	>=dev-python/prometheus-client-0.22[${PYTHON_USEDEP}]
	>=dev-python/protobuf-3[${PYTHON_USEDEP}]
	>=dev-python/psutil-7.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.5[${PYTHON_USEDEP}]
	<dev-python/pydantic-3[${PYTHON_USEDEP}]
	>=dev-python/pyjwt-2.0[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-6.0.3[${PYTHON_USEDEP}]
	>=dev-python/sounddevice-0.5[${PYTHON_USEDEP}]
	>=dev-python/typer-0.15.1[${PYTHON_USEDEP}]
	>=dev-python/types-protobuf-4[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.12[${PYTHON_USEDEP}]
	>=dev-python/watchfiles-1.0[${PYTHON_USEDEP}]
	codecs? ( >=dev-python/numpy-1.26.0[${PYTHON_USEDEP}] )
	images? ( >=dev-python/pillow-13.0.0[${PYTHON_USEDEP}] )
	openai? ( >=dev-python/livekit-plugins-openai-1.8.13[${PYTHON_USEDEP}] )
	silero? ( >=dev-python/livekit-plugins-silero-1.8.13[${PYTHON_USEDEP}] )
"

RESTRICT="test"
