# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="GPU-accelerated robot learning framework built on MuJoCo Warp"
HOMEPAGE="https://github.com/mujocolab/mjlab"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Every test drives a CUDA simulation.
RESTRICT="test"

# Upstream pins are tighter than what this tree carries (it ships warp-lang
# 1.14, mujoco 3.10, pytorch 2.15, rsl-rl-lib 5.5 on Python 3.13-3.15).  Per
# the overlay's "relax to what is in the tree" policy the bounds below keep
# upstream's lower bound and drop the upper ones (tyro is the one exception:
# upstream wants >=1.0.1 and the newest in-tree is 0.9.8); these combinations are not
# tested by upstream.  Plain Python libraries are wrapped in
# python_gen_cond_dep because this ebuild is DISTUTILS_SINGLE_IMPL=1, and only
# the packages that are themselves python-single-r1 take
# ${PYTHON_SINGLE_USEDEP}.
# Upstream also caps requires-python at <3.14 and pins rsl-rl-lib==5.0.1, and
# tensorboard lives in sci-ml in this tree rather than dev-python.  The
# interpreter cap is dropped from the wheel metadata in src_prepare so the
# package can install against the Python this tree's PyTorch is built for;
# upstream has not tested 3.14/3.15.
src_prepare() {
	sed -i -e 's/requires-python = ">=3.10,<3.14"/requires-python = ">=3.10"/' \
		"${S}/pyproject.toml" || die

	distutils-r1_src_prepare
}

RDEPEND="
	dev-python/rsl-rl-lib[${PYTHON_SINGLE_USEDEP}]
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	sci-ml/tensordict[${PYTHON_SINGLE_USEDEP}]
	sci-ml/tensorboard[${PYTHON_SINGLE_USEDEP}]
	dev-python/torchrunx[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/imageio-ffmpeg[${PYTHON_USEDEP}]
		dev-python/mediapy[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/prettytable[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		>=dev-python/tyro-0.9.8[${PYTHON_USEDEP}]
		dev-python/wandb[${PYTHON_USEDEP}]
		>=dev-python/mujoco-warp-3.7.0.1[${PYTHON_USEDEP}]
		>=dev-python/mjviser-0.0.11[${PYTHON_USEDEP}]
		>=dev-python/trimesh-4.8.3[${PYTHON_USEDEP}]
		>=dev-python/viser-1.0.26[${PYTHON_USEDEP}]
		>=dev-python/warp-lang-1.12.0[${PYTHON_USEDEP}]
		>=sci-libs/mujoco-3.7.0[${PYTHON_USEDEP}]
		>=sci-ml/onnxscript-0.5.4[${PYTHON_USEDEP}]
	')
"
# python_gen_cond_dep is needed for BDEPEND too: inside a
# DISTUTILS_SINGLE_IMPL ebuild ${PYTHON_USEDEP} is only meaningful within it.
BDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/uv-build-0.8.19[${PYTHON_USEDEP}]
	')
"
