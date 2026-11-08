# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Transform is the main building block of data pipelines in fastai"
HOMEPAGE="
	https://answerdotai.github.io/fasttransform/
	https://github.com/AnswerDotAI/fasttransform
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/fastcore-2.2.22[${PYTHON_USEDEP}]
	<dev-python/plum-dispatch-2.10[${PYTHON_USEDEP}]
"

RESTRICT="test"
