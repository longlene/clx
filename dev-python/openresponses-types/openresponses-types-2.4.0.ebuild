# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python SDK for OpenResponses specification"
HOMEPAGE="
	https://github.com/mozilla-ai/openresponses-python/
	https://github.com/mozilla-ai/openresponses-python#readme/
	https://github.com/mozilla-ai/openresponses-python/issues/
	https://pypi.org/project/openresponses-types/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/pydantic[${PYTHON_USEDEP}]
"
