# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="The fastai deep learning library"
HOMEPAGE="http://docs.fast.ai/"
SRC_URI="https://github.com/fastai/fastai/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

RDEPEND="${DEPEND}
	<sci-ml/pytorch-3[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-1.10[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchvision-0.11[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		<sci-ml/fastdownload-2[${PYTHON_USEDEP}]
		>=sci-ml/fastdownload-0.0.8[${PYTHON_USEDEP}]
		>=sci-ml/fastcore-2.2.22[${PYTHON_USEDEP}]
		>=dev-python/fasttransform-0.0.3[${PYTHON_USEDEP}]
		dev-python/matplotlib[${PYTHON_USEDEP}]
		dev-python/pandas[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		>=sci-ml/fastprogress-0.2.4[${PYTHON_USEDEP}]
		>=dev-python/pillow-9.0.0[${PYTHON_USEDEP}]
		dev-python/scikit-learn[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		<dev-python/spacy-4[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		<dev-python/plum-dispatch-2.10[${PYTHON_USEDEP}]
		dev-python/cloudpickle[${PYTHON_USEDEP}]
	')
"
