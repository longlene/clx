# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

#DISTUTILS_EXT=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="A framework for efficient model inference with omni-modality models"
HOMEPAGE="
	https://pypi.org/project/vllm-omni/
	https://github.com/vllm-project/vllm-omni
"
SRC_URI="
	https://github.com/vllm-project/vllm-omni/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The dependency list is resolved at build time by setup.py from
# requirements/<device>.txt (common.txt plus, for CUDA, onnxruntime).  The
# exact pins in there -- diffusers==0.42.0, accelerate==1.13.0, kernels==0.16.1,
# cache-dit==1.5.0, aenum==3.1.16, s3tokenizer==0.3.0 -- are kept as lower
# bounds; the one real range is transformers>=5.16.1,<5.23.0.  soxr is an
# exception: upstream wants >=0.5.0.post1 and 0.5.0 is all the tree has.
# onnxruntime comes from guru as sci-libs/onnxruntime (python bindings built
# unconditionally); s3tokenizer is dev-python/s3tokenizer, fetched from PyPI
# because its repository tags stop at v0.25.
#
# vllm is imported by nearly every module of the package yet is deliberately
# absent from upstream's requirements (it is assumed to be installed alongside,
# "match the vLLM 0.34 release range"), so it is spelled out here: vllm-omni
# releases carry the number of the vLLM release they track.
RDEPEND="
	>=sci-ml/vllm-${PV}[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-5.16.1[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/transformers-5.23.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/diffusers-0.42.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/accelerate-1.13.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/cache-dit-1.5.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/openai-whisper-2025.6.25[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/x-transformers-2.12.2[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchsde-0.2.6[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/kernels-0.16.1[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/cosmos-guardrail-0.3.1[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/s3tokenizer-0.3.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=sci-libs/onnxruntime-1.23.2[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-api-1.45.1[${PYTHON_USEDEP}]
		>=dev-python/openai-2.36.0[${PYTHON_USEDEP}]
		dev-python/msgspec[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.9.0[${PYTHON_USEDEP}]
		>=dev-python/av-14.0.0[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.8.0[${PYTHON_USEDEP}]
		>=dev-python/omegaconf-2.3.0[${PYTHON_USEDEP}]
		>=dev-python/soundfile-0.12.1[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66.0[${PYTHON_USEDEP}]
		>=dev-python/imageio-2.37.0[${PYTHON_USEDEP}]
		>=dev-python/imageio-ffmpeg-0.5[${PYTHON_USEDEP}]
		>=dev-python/einops-0.8.1[${PYTHON_USEDEP}]
		>=dev-python/prettytable-3.8.0[${PYTHON_USEDEP}]
		>=dev-python/aenum-3.1.16[${PYTHON_USEDEP}]
		>=dev-python/pyzmq-25.0.0[${PYTHON_USEDEP}]
		>=dev-python/janus-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/msgpack-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.12.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-settings-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/gguf-0.10.0[${PYTHON_USEDEP}]
		>=dev-python/scipy-1.11[${PYTHON_USEDEP}]
		>=dev-python/soxr-0.5.0[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.13[${PYTHON_USEDEP}]
	')
"

BDEPEND="$(python_gen_cond_dep 'dev-python/setuptools-scm[${PYTHON_USEDEP}]')"

RESTRICT="test"

export SETUPTOOLS_SCM_PRETEND_VERSION="${PV}"
