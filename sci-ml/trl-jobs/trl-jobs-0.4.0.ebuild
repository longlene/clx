# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

PYPI_NAME=trl_jobs
inherit distutils-r1 pypi

DESCRIPTION="Train LLM on Hugging Face infra"
HOMEPAGE="https://github.com/huggingface/trl-jobs"
# upstream tags nothing past v0.1.0, so take the release from PyPI
S="${WORKDIR}/${PYPI_NAME}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/huggingface_hub-0.34.4[${PYTHON_SINGLE_USEDEP}]
"

RESTRICT="test"
