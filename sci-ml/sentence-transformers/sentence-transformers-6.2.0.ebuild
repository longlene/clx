# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
# scikit-learn supports at most python3_14
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="State-of-the-Art Text Embeddings"
HOMEPAGE="
	https://www.sbert.net/
	https://github.com/UKPLab/sentence-transformers
"
SRC_URI="https://github.com/UKPLab/sentence-transformers/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/transformers-5.0.0[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/transformers-6.0.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.2.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-1.3.0[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/huggingface_hub-3.0.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.24.0[${PYTHON_USEDEP}]
		>=dev-python/scikit-learn-1.1.0[${PYTHON_USEDEP}]
		>=dev-python/scipy-1.0[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.10.0[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		>=sci-ml/tokenizers-0.19[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"
