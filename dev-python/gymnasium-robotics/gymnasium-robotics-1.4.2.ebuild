# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# pettingzoo stops at python3_14.
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Robotics simulation environments with the Gymnasium API"
HOMEPAGE="https://github.com/Farama-Foundation/Gymnasium-Robotics"
SRC_URI="https://github.com/Farama-Foundation/Gymnasium-Robotics/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Gymnasium-Robotics-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-libs/mujoco-2.2.0[python,${PYTHON_USEDEP}]
	>=sci-ml/gymnasium-1.2.0[${PYTHON_USEDEP}]
	dev-python/imageio[${PYTHON_USEDEP}]
	>=dev-python/jinja2-3.0.3[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	>=dev-python/pettingzoo-1.23[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"

# The suite pins pytest 7.0.1 and needs the retired mujoco_py / mujoco_py_cython3
# bindings in places.
RESTRICT="test"
