# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="twelvelabs"
HOMEPAGE="https://pypi.org/project/twelvelabs/"

LICENSE="TODO"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	=dev-python/httpx-sse-0.4.0[${PYTHON_USEDEP}]
	>=dev-python/httpx-0.21.2[${PYTHON_USEDEP}]
	>=dev-python/pydantic-1.9.2[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.0.0[${PYTHON_USEDEP}]
"

# upstream deps with no ebuild yet: pydantic-core

RESTRICT="test"
