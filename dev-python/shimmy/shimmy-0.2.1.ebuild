# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_NO_NORMALIZE=1
PYPI_PN="Shimmy"
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="API conversions for using RL environments through Gymnasium and PettingZoo"
HOMEPAGE="https://github.com/Farama-Foundation/Shimmy"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/gymnasium-0.27.0[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"

# Its tests pin pytest 7.1.3 and drive the optional backends (ale-py through
# AutoROM, dm-control, open_spiel), none of which is packaged at the versions
# this release expects.
RESTRICT="test"
