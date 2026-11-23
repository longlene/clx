# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Volc TOS (Tinder Object Storage) SDK"
HOMEPAGE="https://pypi.org/project/tos/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# setup.py pins wrapt==1.16.0 and Deprecated>=1.2.13,<2.0.0. The lower bounds
# follow those pins; the <2 cap on Deprecated is dropped because the tree only
# carries the 3.x line and tos only uses the plain @deprecated decorator, whose
# API is unchanged.
RDEPEND="
	>=dev-python/crcmod-1.7[${PYTHON_USEDEP}]
	>=dev-python/deprecated-1.2.13[${PYTHON_USEDEP}]
	dev-python/pytz[${PYTHON_USEDEP}]
	>=dev-python/requests-2.19.1[${PYTHON_USEDEP}]
	<dev-python/requests-3.0.0[${PYTHON_USEDEP}]
	dev-python/six[${PYTHON_USEDEP}]
	>=dev-python/wrapt-1.16.0[${PYTHON_USEDEP}]
"

# The tests upload to a real Volcano Engine TOS bucket.
RESTRICT="test"
