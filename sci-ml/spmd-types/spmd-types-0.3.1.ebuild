# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

PYPI_MODULE_NAME="spmd_types"
inherit distutils-r1 pypi

DESCRIPTION="Type system for distributed (SPMD) tensor computations in PyTorch"
HOMEPAGE="
	https://github.com/meta-pytorch/spmd_types
"

# GitHub tags of this repo ship a stale pyproject.toml version (v0.2.3 and
# v0.2.4 both declare version = "0.2.0"), so use the PyPI sdist.
S="${WORKDIR}/spmd_types-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
"

# tests are not shipped in the sdist
RESTRICT="test"
