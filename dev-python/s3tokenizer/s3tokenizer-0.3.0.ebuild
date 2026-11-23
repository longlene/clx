# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Reverse engineering of the Supervised Semantic Speech Tokenizer"
HOMEPAGE="
	https://github.com/xingchensong/S3Tokenizer
	https://pypi.org/project/s3tokenizer/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The upstream GitHub tags stop at v0.25; the PyPI releases (what CosyVoice and
# sci-ml/vllm-omni consume, pinned as s3tokenizer==0.3.0) are further along, so
# this is fetched from PyPI.
#
# requirements.txt also lists pre-commit, which is a development-time git hook
# tool and not needed to import or run the package.
RDEPEND="
	>=sci-ml/pytorch-2.0.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchaudio[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/einops[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		sci-ml/onnx[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
	')
"

# test_onnx.py and test_batch_efficiency.py both build a model through
# s3tokenizer's download helpers, i.e. they need network access and the
# published checkpoints.
RESTRICT="test"
