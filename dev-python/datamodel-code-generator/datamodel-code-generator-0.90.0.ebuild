# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Datamodel Code Generator"
HOMEPAGE="https://github.com/datamodel-code-generator/datamodel-code-generator"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	<dev-python/argcomplete-4[${PYTHON_USEDEP}]
	<dev-python/genson-2[${PYTHON_USEDEP}]
	<dev-python/inflect-8[${PYTHON_USEDEP}]
	<dev-python/jinja2-4[${PYTHON_USEDEP}]
	<dev-python/pydantic-3[${PYTHON_USEDEP}]
	<dev-python/typing-extensions-5[${PYTHON_USEDEP}]
	>=dev-python/argcomplete-2.10.1[${PYTHON_USEDEP}]
	>=dev-python/black-19.10_beta0[${PYTHON_USEDEP}]
	>=dev-python/black-26.5[${PYTHON_USEDEP}]
	>=dev-python/genson-1.2.1[${PYTHON_USEDEP}]
	>=dev-python/inflect-4.1[${PYTHON_USEDEP}]
	>=dev-python/isort-4.3.21[${PYTHON_USEDEP}]
	>=dev-python/jinja2-2.10.1[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.12[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.14[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-6.0.1[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.16[${PYTHON_USEDEP}]
"

RESTRICT="test"
