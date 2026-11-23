# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# The FA4 line is tagged fa4-v<version> in the flash-attention repository and is
# packaged from flash_attn/cute inside it; the v2.8.x tags of the same repository
# belong to the separate dev-python/flash-attention package.
MY_TAG="fa4-v${PV//_/.}"
MY_P="flash-attention-${MY_TAG}"

DESCRIPTION="Flash Attention implemented with CuTe (CUDA Template Engine)"
HOMEPAGE="
	https://github.com/Dao-AILab/flash-attention
	https://pypi.org/project/flash-attn-4/
"
SRC_URI="https://github.com/Dao-AILab/flash-attention/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}/flash_attn/cute"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Nothing is compiled at build time: the kernels are written in the Python CuTe
# DSL and are lowered through nvidia-cutlass-dsl (plus quack-kernels) at runtime.
RDEPEND="
	>=sci-ml/pytorch-2.7.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/quack-kernels-0.5.3[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/einops[${PYTHON_USEDEP}]
		>=dev-python/nvidia-cutlass-dsl-4.6.2[${PYTHON_USEDEP}]
		dev-python/typing-extensions[${PYTHON_USEDEP}]
		sci-ml/torch-c-dlpack-ext[${PYTHON_USEDEP}]
		<sci-ml/tvm-ffi-0.2[${PYTHON_USEDEP}]
		>=sci-ml/tvm-ffi-0.1.11[${PYTHON_USEDEP}]
	')
"

BDEPEND="
	$(python_gen_cond_dep '>=dev-python/setuptools-scm-8[${PYTHON_USEDEP}]')
"

# The test suite lives in the repository root (outside S) and needs a GPU.
RESTRICT="test"

src_prepare() {
	# The release archive has no .git, and [tool.setuptools_scm] would otherwise
	# fall back to 0.0.0.
	export SETUPTOOLS_SCM_PRETEND_VERSION="${PV/_beta/b}"

	distutils-r1_src_prepare
}
