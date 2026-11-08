# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python supercharged for the fastai library"
HOMEPAGE="
	https://fastcore.fast.ai/
	https://github.com/AnswerDotAI/fastcore
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# 2.x dropped the runtime dependencies the 1.x series had; its backend wants
# setuptools>=77
BDEPEND=">=dev-python/setuptools-77[${PYTHON_USEDEP}]"

RESTRICT="test"
