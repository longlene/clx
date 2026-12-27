# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_PN="prompt_toolkit"
MY_P="${MY_PN}-${PV}"
DESCRIPTION="Library for building powerful interactive command line applications"
HOMEPAGE="https://github.com/prompt-toolkit/python-prompt-toolkit
	https://python-prompt-toolkit.readthedocs.io/en/stable/"
SRC_URI="https://github.com/prompt-toolkit/python-prompt-toolkit/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}/python-prompt-toolkit-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/wcwidth-0.1.4[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
