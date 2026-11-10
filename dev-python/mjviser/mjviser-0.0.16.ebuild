# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..14} )

inherit pypi distutils-r1

DESCRIPTION="MuJoCo viewer built on the Viser web client"
HOMEPAGE="https://github.com/mujocolab/mjviser"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

# Upstream pins are tighter than what this tree carries (it ships
# warp-lang 1.14, mujoco 3.10, pytorch 2.15, rsl-rl-lib 5.5 on Python
# 3.13-3.15).  Per the overlay's "relax to what is in the tree" policy the
# bounds below keep the lower bound from upstream's metadata and drop the
# upper ones; upstream has not tested these combinations.
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	>=dev-python/pillow-12.3[${PYTHON_USEDEP}]
	>=dev-python/trimesh-4.8.3[${PYTHON_USEDEP}]
	>=dev-python/viser-1.1.1[${PYTHON_USEDEP}]
	>=sci-libs/mujoco-3.6.0[${PYTHON_USEDEP}]
"
BDEPEND="
	>=dev-python/uv-build-0.8.19[${PYTHON_USEDEP}]
"
