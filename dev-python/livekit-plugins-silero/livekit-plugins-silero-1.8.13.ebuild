# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="LiveKit Agents plugin for Silero voice activity detection"
HOMEPAGE="
	https://github.com/livekit/agents
	https://pypi.org/project/livekit-plugins-silero/
"

S="${WORKDIR}/livekit_plugins_silero-1.8.13"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/livekit-agents-1.8.13[${PYTHON_USEDEP}]
	>=dev-python/numpy-1.26[${PYTHON_USEDEP}]
	>=sci-libs/onnxruntime-1.18[python,${PYTHON_USEDEP}]
"

RESTRICT="test"
