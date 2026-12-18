# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# dev-python/livekit-plugins-silero caps the LiveKit agent stack at CPython 3.14.
PYTHON_COMPAT=( python3_{13..14} )
COMMIT="999a152bbd90a65f735866fdca977f453a6551dd"
inherit python-single-r1

DESCRIPTION="Local speech-to-speech voice agent over LiveKit with pluggable STT, LLM and TTS"
HOMEPAGE="https://github.com/egotv/open-cascade"
SRC_URI="https://github.com/egotv/open-cascade/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/open-cascade-${COMMIT}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="local-speech test"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="!test? ( test )"

# The six packages pyproject.toml pins, plus aiohttp and numpy which the code
# imports directly.  local-speech is serve/speech.py, the optional local STT and
# voice server (up.sh starts it when STT_PROVIDER or TTS_PROVIDER is local);
# mlx_audio, its Apple Silicon path, has no Linux build and is not packaged, so
# that variant of the speech server needs the CUDA build of PyTorch.
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/aiohttp[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/python-dotenv[${PYTHON_USEDEP}]
		>=dev-python/livekit-agents-1.8.1[openai,silero,${PYTHON_USEDEP}]
		<dev-python/livekit-agents-1.9[openai,silero,${PYTHON_USEDEP}]
		>=dev-python/livekit-api-1.0[${PYTHON_USEDEP}]
		>=dev-python/livekit-plugins-cartesia-1.8.1[${PYTHON_USEDEP}]
		<dev-python/livekit-plugins-cartesia-1.9[${PYTHON_USEDEP}]
		>=dev-python/livekit-plugins-deepgram-1.8.1[${PYTHON_USEDEP}]
		<dev-python/livekit-plugins-deepgram-1.9[${PYTHON_USEDEP}]
		>=dev-python/livekit-plugins-elevenlabs-1.8.1[${PYTHON_USEDEP}]
		<dev-python/livekit-plugins-elevenlabs-1.9[${PYTHON_USEDEP}]
	')
	local-speech? (
		$(python_gen_cond_dep '
			dev-python/onnx-asr[cpu,hub,${PYTHON_USEDEP}]
			sci-libs/onnxruntime[python,${PYTHON_USEDEP}]
		')
		sci-ml/qwen-tts[${PYTHON_SINGLE_USEDEP}]
		sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	test? (
		$(python_gen_cond_dep 'dev-python/pytest[${PYTHON_USEDEP}]')
	)
"

PATCHES=(
	"${FILESDIR}/${P}-system-config.patch"
)

src_prepare() {
	default
	# The patch carries the plain /etc path; make it respect a prefix.
	sed -i -e "s@\"/etc/${PN}/@\"${EPREFIX}/etc/${PN}/@" agent.py web/server.py || die
}

src_install() {
	local appdir="/opt/${PN}"

	# up.sh is upstream's bootstrap for a source checkout: it installs uv and
	# livekit-server with their makers' installers and starts everything with
	# "uv run", which would bypass the package manager.  The wrappers below run
	# the agent and the call page against the system Python instead.
	rm -rf up.sh Dockerfile docker-compose.yml tests uv.lock .dockerignore || die

	# agent.py and web/server.py resolve kit/, serve/voices/ and their own
	# directory from __file__, so the tree keeps its repository layout.
	insinto "${appdir}"
	doins agent.py README.md THIRD-PARTY.md
	doins -r kit serve web
	python_optimize "${ED}${appdir}"

	insinto /etc/${PN}
	newins .env.example .env.example

	local f
	for f in open-cascade:agent.py open-cascade-web:web/server.py; do
		printf '#!/bin/sh\n# Settings come from the environment or from %s/etc/%s/.env.\nexec %s "%s/%s" "$@"\n' \
			"${EPREFIX}" "${PN}" "${EPYTHON}" "${appdir}" "${f#*:}" > "${T}/${f%%:*}" || die
		newbin "${T}/${f%%:*}" "${f%%:*}" || die
	done

	dodoc README.md THIRD-PARTY.md LICENSE
	dodoc docs/call.jpg
}

src_test() {
	# [tool.pytest.ini_options] in pyproject.toml puts the source tree on
	# PYTHONPATH; the tests need no network and no models.
	"${EPYTHON}" -m pytest -q tests || die
}
