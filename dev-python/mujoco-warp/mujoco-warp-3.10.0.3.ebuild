# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="mujoco_warp"
MY_P="${MY_PN}-${PV}"
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="GPU-optimised MuJoCo reimplemented in Warp for massively parallel simulation"
HOMEPAGE="https://github.com/google-deepmind/mujoco_warp"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# The test suite needs a CUDA device.
RESTRICT="test"

# Upstream pins are tighter than what this tree carries (it ships
# warp-lang 1.14, mujoco 3.10, pytorch 2.15, rsl-rl-lib 5.5 on Python
# 3.13-3.15).  Per the overlay's "relax to what is in the tree" policy the
# bounds below keep the lower bound from upstream's metadata and drop the
# upper ones; upstream has not tested these combinations.
# 3.10.0.x is the mujoco_warp series that matches this tree's sci-libs/mujoco
# 3.10.0; later series (3.11+, 4.0) require a newer mujoco than is packaged.
RDEPEND="
	dev-python/absl-py[${PYTHON_USEDEP}]
	dev-python/etils[epath,${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	>=dev-python/warp-lang-1.14[${PYTHON_USEDEP}]
	>=sci-libs/mujoco-3.9.0[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"
