# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
# scikit-learn and onnx are built with python3_14 at most
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

# Upstream renamed the repository: NVIDIA-NeMo/NeMo -> NVIDIA-NeMo/Speech;
# LLM/VLM training lives in NVIDIA-NeMo/Automodel.
DESCRIPTION="Toolkit for Conversational AI: ASR, TTS, and SpeechLM models"
HOMEPAGE="
	https://github.com/NVIDIA-NeMo/Speech/
	https://docs.nvidia.com/nemo/speech/latest/
"
SRC_URI="https://github.com/NVIDIA-NeMo/Speech/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}/Speech-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream additionally declares dev-python/aistore, which nothing in NeMo
# imports; its RDEPEND on dev-python/overrides is masked for removal in
# ::gentoo (bug #982608), so it is left out here.
RDEPEND="
	>=sci-ml/huggingface_hub-0.24[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.6.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/tensorboard[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/cuda-bindings[${PYTHON_USEDEP}]
		>=dev-python/fsspec-2024.12.0[${PYTHON_USEDEP}]
		>=dev-python/numba-cuda-0.15.1[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.22.0[${PYTHON_USEDEP}]
		>=sci-ml/onnx-1.7.0[${PYTHON_USEDEP}]
		dev-python/scikit-learn[${PYTHON_USEDEP}]
		dev-python/smart-open[${PYTHON_USEDEP}]
		dev-python/text-unidecode[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.41.0[${PYTHON_USEDEP}]
		dev-python/wrapt[${PYTHON_USEDEP}]
	')
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	default
	rm -rf examples scripts tests
}
