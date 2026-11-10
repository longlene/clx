# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="Download files or folders from Google Drive from a URL or ID"
HOMEPAGE="https://github.com/wkentaro/gdown"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# No test support: the upstream suite contacts Google Drive.
RESTRICT="test"

RDEPEND="
	dev-python/beautifulsoup4[${PYTHON_USEDEP}]
	dev-python/filelock[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/tqdm[${PYTHON_USEDEP}]
	dev-python/urllib3[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatchling[${PYTHON_USEDEP}]
"
