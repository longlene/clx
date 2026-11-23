# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_PN="LightX2V"
MY_P="${MY_PN}-${PV}"

DESCRIPTION="Lightweight image, video and action generation inference framework"
HOMEPAGE="
	https://github.com/ModelTC/LightX2V
	https://lightx2v-en.readthedocs.io/en/latest/
"
SRC_URI="https://github.com/ModelTC/${MY_PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream tags ${PV} while pyproject.toml and lightx2v/__init__.py still say
# 0.5.0, so the wheel metadata lags the release tag; ${PV} follows the tag.
#
# lightx2v_kernel/ in the tree is a separate distribution of NVIDIA CUDA kernels
# (lightx2v_kernel_nvidia, its own pyproject.toml and CMakeLists.txt; excluded
# from this wheel by [tool.setuptools.packages.find]). The code imports it
# guarded by a name check on ImportError, so it is optional and packaged
# separately.
#
# The dependency list is the union of pyproject.toml's dependencies and the
# requirements.txt that upstream's README tells users to install (the latter adds
# torchao, langdetect, sgl-kernel, zmq, jsonschema, pymongo and modelscope).
# Upstream pins redis==6.4.0 and alibabacloud_dypnsapi20170525==1.2.2; both are
# taken as lower bounds here. "zmq" in requirements.txt is the legacy PyPI name
# for pyzmq. sgl-kernel is what sci-ml/sglang-kernel used to be called.
# "decord" is taken from sci-ml/decord2: dmlc/decord 0.6.0 (the last release
# of the original project, June 2021) no longer compiles against modern FFmpeg -
# src/video/ffmpeg/ffmpeg_common.h uses AVBSFContext without <libavcodec/bsf.h>
# and src/audio/audio_reader.cc uses the AVCodecParameters::channels /
# av_get_default_channel_layout() API that FFmpeg 5.1 removed - while decord2 is
# the same code base ported to it (ch_layout.nb_channels, av_channel_layout_default)
# and installs the same "decord" module.
# qtorch and torchada are single-implementation packages of their own (they are
# tied to the installed PyTorch), so they belong in the plain block rather than
# in the python_gen_cond_dep one.
RDEPEND="
	>=sci-ml/pytorch-2.1.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchvision[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchaudio[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchao[${PYTHON_SINGLE_USEDEP}]
	sci-ml/diffusers[${PYTHON_SINGLE_USEDEP}]
	sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	sci-ml/accelerate[${PYTHON_SINGLE_USEDEP}]
	sci-ml/peft[${PYTHON_SINGLE_USEDEP}]
	sci-ml/sglang-kernel[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/comfy-kitchen-0.2.15[${PYTHON_SINGLE_USEDEP}]
	dev-python/qtorch[${PYTHON_SINGLE_USEDEP}]
	dev-python/torchada[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/aio-pika-0.9[${PYTHON_USEDEP}]
		>=dev-python/aiohttp-3.9[${PYTHON_USEDEP}]
		>=dev-python/aioboto3-12.0.0[${PYTHON_USEDEP}]
		>=dev-python/asyncpg-0.27.0[${PYTHON_USEDEP}]
		>=dev-python/av-17[${PYTHON_USEDEP}]
		>=dev-python/alibabacloud-dypnsapi20170525-1.2.2[${PYTHON_USEDEP}]
		sci-ml/decord2[${PYTHON_USEDEP}]
		dev-python/einops[${PYTHON_USEDEP}]
		dev-python/fastapi[${PYTHON_USEDEP}]
		dev-python/ftfy[${PYTHON_USEDEP}]
		dev-python/gguf[${PYTHON_USEDEP}]
		dev-python/imageio[${PYTHON_USEDEP}]
		dev-python/imageio-ffmpeg[${PYTHON_USEDEP}]
		dev-python/jsonschema[${PYTHON_USEDEP}]
		>=dev-python/langdetect-1.0.9[${PYTHON_USEDEP}]
		dev-python/loguru[${PYTHON_USEDEP}]
		dev-python/omegaconf[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/prometheus-client[${PYTHON_USEDEP}]
		dev-python/pydantic[${PYTHON_USEDEP}]
		dev-python/pyjwt[${PYTHON_USEDEP}]
		>=dev-python/python-multipart-0.0.18[${PYTHON_USEDEP}]
		dev-python/pyzmq[${PYTHON_USEDEP}]
		dev-python/pymongo[${PYTHON_USEDEP}]
		dev-python/redis[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		dev-python/swanlab[${PYTHON_USEDEP}]
		>=sci-ml/tokenizers-0.23.3[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.4.0[${PYTHON_USEDEP}]
		sci-ml/modelscope[${PYTHON_USEDEP}]
		dev-python/tos[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		dev-python/uvicorn[${PYTHON_USEDEP}]
		media-libs/opencv[python,${PYTHON_USEDEP}]
	')
"

DEPEND="
	${RDEPEND}
"

BDEPEND="
	dev-build/ninja
"

# tests/ and test_cases/ run full video generation pipelines, which needs a GPU
# and multi-gigabyte model weights downloaded from Hugging Face.
RESTRICT="test"
