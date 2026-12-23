# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Accelerate inference with Intel optimization tools"
HOMEPAGE="
	https://github.com/huggingface/optimum-intel
"
SRC_URI="https://github.com/huggingface/optimum-intel/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream pins huggingface-hub<2.0, but that is uninstallable alongside the
# transformers>=5.25 this overlay tracks (which needs hf_hub>=2.4). Loosened to
# <3 here; runtime compatibility against hf_hub 2.x is not upstream-tested.
RDEPEND="
	>=sci-ml/pytorch-2.1.0[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/pytorch-2.16[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/optimum-2.3.0[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/optimum-2.4.0[${PYTHON_SINGLE_USEDEP}]
		>=sci-ml/transformers-4.51[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-0.23.2[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/huggingface_hub-3[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/nncf-3.3.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/openvino-2026[python,${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/openvino-tokenizers-2026[python,${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchvision[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/requests-2.33[${PYTHON_USEDEP}]
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
"

EPYTEST_PLUGINS=( )
distutils_enable_tests pytest

PATCHES=(
	"${FILESDIR}"/cli-fix.patch
)
