EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="Low-level Kaggle API client library generated from service protos"
HOMEPAGE="https://github.com/Kaggle/kagglehub/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/requests[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatchling[${PYTHON_USEDEP}]
"

RESTRICT="test"
