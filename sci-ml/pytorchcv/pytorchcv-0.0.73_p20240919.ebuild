# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# pytorchcv imports torch from nearly every module, and sci-ml/pytorch is a
# python-single-r1 package in this tree, so this has to be single-implementation
# as well. (Listing it as multi-impl was what made the old ebuild invalid: its
# BDEPEND used ${PYTHON_SINGLE_USEDEP}, which python-r1 never defines, and
# portage then rejected the metadata with "Invalid use dep: ''".)
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

EGIT_COMMIT="7f31dc8fe521e99012ac863a946e10a314118c16"

DESCRIPTION="Computer vision models on PyTorch"
HOMEPAGE="https://github.com/osmr/pytorchcv"
SRC_URI="
	https://github.com/osmr/pytorchcv/archive/${EGIT_COMMIT}.tar.gz -> ${P}.gh.tar.gz
"

S="${WORKDIR}"/pytorchcv-${EGIT_COMMIT}

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# setup.py only imports io, so nothing but numpy is needed to build. The old
# BDEPEND on dev-python/requests and sci-ml/torchvision was wrong: neither is
# imported by setup.py, and torchvision is not imported by the package either.
RDEPEND="
	>=sci-ml/pytorch-2.0.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.21[${PYTHON_USEDEP}]
	')
"

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
	')
"

# The pytorchcv.nemo subpackage additionally needs dev-python/librosa; the test
# suite downloads pretrained weights.
RESTRICT="test"
