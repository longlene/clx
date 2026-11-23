# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_PN="humming"
MY_P="${MY_PN}-${PV}"

DESCRIPTION="JIT-compiled GPU GEMM kernels for quantized inference"
HOMEPAGE="
	https://github.com/vllm-project/humming
	https://pypi.org/project/humming-kernels/
"
SRC_URI="https://github.com/vllm-project/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The kernels are compiled at runtime: importing humming.utils.nvrtc calls
# build_nvrtc_compile_binary_in_bg(), which compiles humming/csrc/nvrtc_compile.cpp
# against the CUDA headers and links nvrtc, then JIT-compiles the .cu sources in
# humming/csrc through it. So the CUDA toolkit has to be present on the merging
# machine, not just at build time (upstream encodes the same requirement in its
# cu12/cu13 optional-dependency extras).
RDEPEND="
	>=sci-ml/pytorch-2.7.0[${PYTHON_SINGLE_USEDEP}]
	dev-util/nvidia-cuda-toolkit
	$(python_gen_cond_dep '
		dev-python/cuda-bindings[${PYTHON_USEDEP}]
		dev-python/jinja2[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/tabulate[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		>=dev-python/triton-3.0.0[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.4.0[${PYTHON_USEDEP}]
	')
"

BDEPEND="
	$(python_gen_cond_dep '>=dev-python/setuptools-scm-8[${PYTHON_USEDEP}]')
"

# tests/ compiles and runs the kernels on a GPU.
RESTRICT="test"

src_prepare() {
	# The release tarball has no .git, so setuptools_scm (dynamic version) would
	# fall back to its "0.0.0" placeholder.
	export SETUPTOOLS_SCM_PRETEND_VERSION="${PV}"

	distutils-r1_src_prepare
}
