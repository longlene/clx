# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Deserialize Lua torch-serialized objects from Python"
HOMEPAGE="
	https://github.com/bshillingford/python-torchfile
	https://pypi.org/project/torchfile/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# A single module (setup.py uses py_modules) whose only import outside the
# standard library is numpy.
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
"

# tests.py regenerates its fixtures with the Lua torch writer when they are
# missing, so the shipped suite cannot run without a Torch 7 installation.
RESTRICT="test"
