# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Signatures for entire Python programs. Extract the structure, the frame, the skeleton of your projec"
HOMEPAGE="https://mkdocstrings.github.io/griffe/changelog"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/griffelib-2.4.1[${PYTHON_USEDEP}]
"

# upstream deps with no ebuild yet: griffecli

RESTRICT="test"
