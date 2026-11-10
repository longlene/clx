# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="Distributed launcher for PyTorch jobs over several nodes"
HOMEPAGE="https://torchrun.xyz https://github.com/apoorvkh/torchrunx"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Tests allocate GPUs and open TCP listeners across hosts.
RESTRICT="test"

# Upstream pins are tighter than what this tree carries (it ships warp-lang
# 1.14, mujoco 3.10, pytorch 2.15, rsl-rl-lib 5.5 on Python 3.13-3.15).  Per
# the overlay's "relax to what is in the tree" policy the bounds below keep
# upstream's lower bound and drop the upper ones; these combinations are not
# tested by upstream.  Plain Python libraries are wrapped in
# python_gen_cond_dep because this ebuild is DISTUTILS_SINGLE_IMPL=1, and only
# the packages that are themselves python-single-r1 take
# ${PYTHON_SINGLE_USEDEP}.
RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/cloudpickle[${PYTHON_USEDEP}]
		>=dev-python/fabric-3.2[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
	')
"
# python_gen_cond_dep is needed for BDEPEND too: inside a
# DISTUTILS_SINGLE_IMPL ebuild ${PYTHON_USEDEP} is only meaningful within it.
BDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/uv-build-0.8.19[${PYTHON_USEDEP}]
	')
"
