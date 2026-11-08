# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Easily download, verify, and extract archives"
HOMEPAGE="
	https://fastdownload.fast.ai/
	https://github.com/AnswerDotAI/fastdownload
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/fastcore-1.3.26[${PYTHON_USEDEP}]
	sci-ml/fastprogress[${PYTHON_USEDEP}]
"

# 0.0.8 builds through pyproject.toml, so the ::gentoo pkg_resources
# setup.py patch is no longer needed
RESTRICT="test"
