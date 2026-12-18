# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="JSON serialization and deserialization support for Smithy"
HOMEPAGE="https://github.com/smithy-lang/smithy-python"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	${PYTHON_DEPS}
	>=dev-python/smithy-core-0.13.0[${PYTHON_USEDEP}]
	<dev-python/smithy-core-0.14[${PYTHON_USEDEP}]
"
