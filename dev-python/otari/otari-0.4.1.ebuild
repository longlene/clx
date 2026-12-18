# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python client for the otari gateway"
HOMEPAGE="
	https://github.com/mozilla-ai/otari-sdk-python/
	https://github.com/mozilla-ai/otari-sdk-python/issues/
	https://mozilla-ai.github.io/otari/
	https://pypi.org/project/otari/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# extra not offered: dev: dev-only or author-omitted

RDEPEND="
	>=dev-python/httpx-0.25.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/python-dateutil-2.8.2[${PYTHON_USEDEP}]
	>=dev-python/urllib3-2.1.0[${PYTHON_USEDEP}]
"
