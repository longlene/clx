# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Kernel Library for LLM Serving"
HOMEPAGE="
	https://pypi.org/project/flashinfer-python/
	https://github.com/flashinfer-ai/flashinfer
	https://flashinfer.ai/
"
SRC_URI="https://github.com/flashinfer-ai/flashinfer/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# the wheel also ships licenses/ for the code it bundles: kda-for-kda, fmt,
# spdlog and cudnn-frontend are MIT, cutlass and flash-attention3 are BSD
LICENSE="Apache-2.0 BSD MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	>=dev-libs/cuda-tile-1.4.0[python,${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=sci-ml/tvm-ffi-0.1.11[${PYTHON_USEDEP}]
		<sci-ml/tvm-ffi-0.2[${PYTHON_USEDEP}]
		dev-python/click[${PYTHON_USEDEP}]
		>=dev-python/cuda-python-12.0[${PYTHON_USEDEP}]
		dev-python/einops[${PYTHON_USEDEP}]
		>=dev-python/nccl4py-0.4.1[${PYTHON_USEDEP}]
		>=dev-python/nccl-extensions-0.1.0[${PYTHON_USEDEP}]
		dev-python/ninja[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		>=dev-python/nvidia-cudnn-frontend-1.32.0[${PYTHON_USEDEP}]
		>=dev-python/nvidia-cutlass-dsl-4.8.0[${PYTHON_USEDEP}]
		dev-python/nvidia-ml-py[${PYTHON_USEDEP}]
		>=dev-python/packaging-24.2[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/tabulate[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
	')
"
# build-backend = "build_backend" (backend-path = ["."]) runs against the
# pyproject build-system requires, which standalone mode does not install.
# The test? block mirrors requirements-test.txt; that suite launches kernels,
# so it additionally needs a working CUDA device and stays off by default.
BDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/packaging-24.2[${PYTHON_USEDEP}]
		>=dev-python/setuptools-77[${PYTHON_USEDEP}]
		>=sci-ml/tvm-ffi-0.1.11[${PYTHON_USEDEP}]
		<sci-ml/tvm-ffi-0.2[${PYTHON_USEDEP}]
	')
	test? (
		$(python_gen_cond_dep '
			>=dev-python/markdown-it-py-2.2.0[${PYTHON_USEDEP}]
			>=dev-python/pygments-2.13.0[${PYTHON_USEDEP}]
			>=dev-python/pytest-timeout-2.4.0[${PYTHON_USEDEP}]
			>=dev-python/rich-13[${PYTHON_USEDEP}]
			>=sci-ml/safetensors-0.6[${PYTHON_USEDEP}]
		')
	)
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
