# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..15} )
inherit python-single-r1

DESCRIPTION="GLaDOS text-to-speech engine (Forward Tacotron + HiFiGAN voice model)"
HOMEPAGE="https://github.com/R2D2FISH/glados-tts"
# the .pt weights are git-lfs objects; media.githubusercontent.com serves them raw
LFS_BASE="https://media.githubusercontent.com/media/R2D2FISH/glados-tts/v${PV}/models"
SRC_URI="
	https://github.com/R2D2FISH/glados-tts/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${LFS_BASE}/glados.pt -> ${PN}-glados.pt
	${LFS_BASE}/glados-new.pt -> ${PN}-glados-new.pt
	${LFS_BASE}/vocoder-gpu.pt -> ${PN}-vocoder-gpu.pt
	${LFS_BASE}/vocoder-cpu-hq.pt -> ${PN}-vocoder-cpu-hq.pt
	${LFS_BASE}/vocoder-cpu-lq.pt -> ${PN}-vocoder-cpu-lq.pt
	${LFS_BASE}/en_us_cmudict_ipa_forward.pt -> ${PN}-en_us_cmudict_ipa_forward.pt
	${LFS_BASE}/emb/glados_p1.pt -> ${PN}-glados_p1.pt
	${LFS_BASE}/emb/glados_p2.pt -> ${PN}-glados_p2.pt
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# upstream pins are loose (~=); the system's current versions are used as-is.
# glados.py downloads the NLTK punkt tokenizer data into $HOME on first run
# (network at runtime), and plays audio through aplay (pydub).
RDEPEND="
	${PYTHON_DEPS}
	media-sound/alsa-utils
	>=sci-ml/deep-phonemizer-0.0.19[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.0.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/inflect[${PYTHON_USEDEP}]
		dev-python/nltk[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.23.5[${PYTHON_USEDEP}]
		dev-python/pandas[${PYTHON_USEDEP}]
		dev-python/pydub[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		dev-python/unidecode[${PYTHON_USEDEP}]
	')
"

src_prepare() {
	default
	local f
	# replace the git-lfs pointer stubs with the real weights
	for f in glados.pt glados-new.pt vocoder-gpu.pt vocoder-cpu-hq.pt \
		vocoder-cpu-lq.pt en_us_cmudict_ipa_forward.pt; do
		cp "${DISTDIR}/${PN}-${f}" "models/${f}" || die
	done
	for f in glados_p1.pt glados_p2.pt; do
		cp "${DISTDIR}/${PN}-${f}" "models/emb/${f}" || die
	done
}

src_install() {
	insinto /usr/share/${PN}
	doins -r utils
	doins glados.py engine.py
	insinto /usr/share/${PN}/models
	doins models/*.pt
	insinto /usr/share/${PN}/models/emb
	doins models/emb/*.pt

	# the app chdir's to its data dir because every model path is relative
	printf '#!/bin/sh\ncd /usr/share/%s || exit 1\nexec "%s" glados.py "$@"\n' \
		"${PN}" "${PYTHON}" > "${T}/glados-tts-wrapper" || die
	newbin "${T}/glados-tts-wrapper" glados-tts

	einstalldocs
}
