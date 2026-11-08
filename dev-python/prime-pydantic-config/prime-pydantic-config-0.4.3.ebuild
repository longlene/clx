# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Pydantic-driven CLI with TOML/YAML config file support for ML"
HOMEPAGE="https://github.com/PrimeIntellect-ai/pydantic-config"

LICENSE="TODO"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/pydantic-2.0.0[${PYTHON_USEDEP}]
"

RESTRICT="test"
