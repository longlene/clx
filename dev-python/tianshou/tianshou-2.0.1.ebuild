# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=poetry
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Elegant deep reinforcement learning library built on PyTorch"
HOMEPAGE="https://github.com/thu-ml/tianshou"
SRC_URI="https://github.com/thu-ml/tianshou/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="argparse atari box2d classic-control envpool eval mujoco pybullet robotics vizdoom"

# The upstream suite (poe test = pytest test) trains a policy of every algorithm
# until it converges, on env backends that are optional here, and runs for hours
# on upstream CI; it also needs networkx, pygame, pymunk, scipy and ray. Tests
# are therefore not run.
RESTRICT="test"

# The PyPI requirements carry upper bounds (^2.0 for torch, <3 for pandas,
# <20.17 for virtualenv, ...) that the tree has already outgrown, so only the
# lower bounds are declared. torch excludes 2.0.1 and 2.1.0 upstream; both are
# far older than anything this tree offers.
RDEPEND="
	>=sci-ml/pytorch-2.0.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/tensorboard-2.5.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/deepdiff-7.0.1[${PYTHON_USEDEP}]
		>=sci-ml/gymnasium-0.28.0[${PYTHON_USEDEP}]
		>=dev-python/h5py-3.9.0[${PYTHON_USEDEP}]
		>=dev-python/matplotlib-3.0.0[${PYTHON_USEDEP}]
		>=dev-python/numba-0.60.0[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.24.4[${PYTHON_USEDEP}]
		>=dev-python/overrides-7.4.0[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		>=dev-python/pandas-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/pettingzoo-1.22[${PYTHON_USEDEP}]
		>=dev-python/sensai-utils-1.6.0[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		>=dev-python/virtualenv-20.4.3[${PYTHON_USEDEP}]
		argparse? (
			>=dev-python/docstring-parser-0.15[${PYTHON_USEDEP}]
			>=dev-python/jsonargparse-4.24.1[${PYTHON_USEDEP}]
		)
		atari? (
			>=dev-python/ale-py-0.8.1[${PYTHON_USEDEP}]
			>=dev-python/autorom-0.4.2[${PYTHON_USEDEP}]
			media-libs/opencv[python(+),${PYTHON_USEDEP}]
			>=dev-python/shimmy-0.1.0[${PYTHON_USEDEP}]
		)
		box2d? (
			>=dev-python/box2d-py-2.3.5[${PYTHON_USEDEP}]
			>=dev-python/pygame-2.1.3[${PYTHON_USEDEP}]
		)
		classic-control? ( >=dev-python/pygame-2.1.3[${PYTHON_USEDEP}] )
		envpool? ( >=dev-python/envpool-0.8.2[${PYTHON_USEDEP}] )
		eval? (
			>=dev-python/arch-5.4.0[${PYTHON_USEDEP}]
			>=dev-python/docstring-parser-0.15[${PYTHON_USEDEP}]
			dev-python/joblib[${PYTHON_USEDEP}]
			>=dev-python/jsonargparse-4.24.1[${PYTHON_USEDEP}]
			>=dev-python/rliable-1.2.0[${PYTHON_USEDEP}]
			dev-python/scipy[${PYTHON_USEDEP}]
		)
		mujoco? (
			>=dev-python/imageio-2.14.1[${PYTHON_USEDEP}]
			>=sci-libs/mujoco-2.1.5[python,${PYTHON_USEDEP}]
		)
		pybullet? ( dev-python/pybullet[${PYTHON_USEDEP}] )
		robotics? ( dev-python/gymnasium-robotics[${PYTHON_USEDEP}] )
		vizdoom? ( sci-ml/vizdoom[${PYTHON_USEDEP}] )
	')
"

# The box2d extra lists the swig wheel; on Gentoo that is the dev-lang/swig
# tool, needed to build dev-python/box2d-py rather than this package.
DEPEND="
	${RDEPEND}
	box2d? ( dev-lang/swig )
"
