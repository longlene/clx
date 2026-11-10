# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_COMMIT="57d13ead53206a6bf0db3d66f86506ae8c2ce01a"

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="BAM: actuator models (friction, backlash, current) for simulation"
HOMEPAGE="https://github.com/Rhoban/bam"
SRC_URI="https://github.com/Rhoban/bam/archive/${EGIT_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/bam-${EGIT_COMMIT}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Identification tests drive real Dynamixel/XL330 hardware over a serial port.
RESTRICT="test"

# Snapshotted from the mjlab_frictionloss branch, not from PyPI: the released
# better-actuator-models 1.0.3 does not have bam.mjlab (BamActuator /
# BamActuatorCfg), which is what mjlab and mjlab-microduck import.  The branch
# still declares version 1.0.1 in its pyproject.toml, hence PV.
# Upstream caps requires-python at <3.13 (a bam dependency that has since been
# resolved in this tree); the cap is dropped in src_prepare so the package can
# be installed for the Python this tree's PyTorch stack was built against.
src_prepare() {
	sed -i -e 's/requires-python = ">=3.12,<3.13"/requires-python = ">=3.12"/' \
		"${S}/pyproject.toml" || die

	distutils-r1_src_prepare
}

# mjlab is itself DISTUTILS_SINGLE_IMPL, which forces this ebuild to be
# single-impl as well; the plain Python libraries therefore sit inside
# python_gen_cond_dep.
RDEPEND="
	dev-python/mjlab[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/colorama[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		>=dev-python/mujoco-warp-3.7[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		>=dev-python/warp-lang-1.12[${PYTHON_USEDEP}]
		>=sci-libs/mujoco-3.7[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/setuptools-77[${PYTHON_USEDEP}]
	')
"
