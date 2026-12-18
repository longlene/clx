# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python client for the encrypted HTTP body protocol"
HOMEPAGE="
	https://pypi.org/project/tinfoil-ehbp/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# extra not offered: dev: dev-only or author-omitted

RDEPEND="
	>=dev-python/cryptography-48[${PYTHON_USEDEP}]
	>=dev-python/httpx-0.27[${PYTHON_USEDEP}]
	>=dev-python/pyhpke-0.6[${PYTHON_USEDEP}]
"
