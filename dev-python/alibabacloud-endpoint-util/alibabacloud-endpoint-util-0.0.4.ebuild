# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="The endpoint-util module of alibabaCloud Python SDK"
HOMEPAGE="https://pypi.org/project/alibabacloud-endpoint-util/"

# PKG-INFO declares Apache License 2.0; the sdist ships no license text.
LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# No runtime dependencies.
