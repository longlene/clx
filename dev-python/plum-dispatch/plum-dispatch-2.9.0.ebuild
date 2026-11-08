# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )
PYPI_PN="plum_dispatch"

inherit distutils-r1 pypi

DESCRIPTION="Functor-style multiple dispatch for Python"
HOMEPAGE="
	https://beartype.github.io/plum/
	https://github.com/beartype/plum
"
S="${WORKDIR}/plum_dispatch-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	$(python_gen_cond_dep '>=dev-python/beartype-0.16.2[${PYTHON_USEDEP}]' 3.13)
	$(python_gen_cond_dep '>=dev-python/beartype-0.22.2[${PYTHON_USEDEP}]' 3.14 3.15)
	>=dev-python/rich-10.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.9.0[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatch-vcs[${PYTHON_USEDEP}]
	dev-python/hatchling[${PYTHON_USEDEP}]
"

RESTRICT="test"
