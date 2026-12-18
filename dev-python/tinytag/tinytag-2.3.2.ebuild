# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=flit
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Read audio file metadata"
HOMEPAGE="
	https://github.com/tinytag/tinytag/
	https://pypi.org/project/tinytag/
"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# extra not offered: dev: dev-only or author-omitted
