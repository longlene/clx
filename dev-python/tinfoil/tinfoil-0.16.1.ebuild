# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python client for Tinfoil"
HOMEPAGE="
	https://pypi.org/project/tinfoil/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="openai"

RDEPEND="
	>=dev-python/cryptography-48[${PYTHON_USEDEP}]
	>=dev-python/httpx-0.28[${PYTHON_USEDEP}]
	>=dev-python/rfc3161-client-1.0.7[${PYTHON_USEDEP}]
	>=dev-python/sigstore-models-0.0.6[${PYTHON_USEDEP}]
	>=dev-python/tinfoil-ehbp-0.8.0[${PYTHON_USEDEP}]
	openai? (
		>=dev-python/openai-3.26.0[${PYTHON_USEDEP}]
	)
"
