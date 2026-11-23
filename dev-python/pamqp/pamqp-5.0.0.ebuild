# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="AMQP 0-9-1 frame encoder and decoder"
HOMEPAGE="https://pypi.org/project/pamqp/ https://github.com/gmr/pamqp"

# The sdist ships no license text; pyproject.toml declares
# license = "BSD-3-Clause" with license-files = ["LICENSE"].
LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# No runtime dependencies: lxml/requests/yapf belong to the codegen extra that
# regenerates the frame codecs from the protocol specification.
distutils_enable_tests pytest
