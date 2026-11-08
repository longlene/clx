EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="Kaggle official library for downloading and publishing assets"
HOMEPAGE="https://github.com/Kaggle/kagglehub/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/certifi-2026.10.19[${PYTHON_USEDEP}]
	>=dev-python/kagglesdk-0.1.38[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/tqdm[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatchling[${PYTHON_USEDEP}]
"

# upstream test-suite needs network access to Kaggle
RESTRICT="test"
