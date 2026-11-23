# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# torch is a single-implementation package here, so qtorch must be built for
# the same interpreter as the installed PyTorch.
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Low-Precision Arithmetic Simulation in Pytorch"
HOMEPAGE="https://pypi.org/project/qtorch/"

# The sdist has no license file; setup.py declares license="MIT".
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# qtorch ships the .cpp/.cu sources of its kernels and compiles them through
# torch.utils.cpp_extension.load() at import time (the CPU extension on import,
# the CUDA one when CUDA is available), so the compiler front end and the CUDA
# toolkit are runtime dependencies and nothing is built here.
RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
	')
	dev-build/ninja
	dev-util/nvidia-cuda-toolkit
"

# The test suite drives the JIT-compiled CUDA kernels on real hardware.
RESTRICT="test"
