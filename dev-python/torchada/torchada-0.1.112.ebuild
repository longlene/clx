# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# torch is a single-implementation package here, so torchada must be built for
# the same interpreter as the installed PyTorch.
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Adapter package for torch_musa to act exactly like PyTorch CUDA"
HOMEPAGE="https://pypi.org/project/torchada/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
"

# The suite is large and mostly mocks the torch/musa boundary (637 passed here)
# but it also initialises a CUDA context in 96 tests plus 32 fixtures, so it
# cannot be run on a headless machine without a CUDA-capable device.
RESTRICT="test"
