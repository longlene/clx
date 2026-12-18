# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Microsoft Azure AI Content Safety Client Library for Python"
HOMEPAGE="
	https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/
	https://pypi.org/project/azure-ai-contentsafety/
"

# The sdist keeps the hyphenated project name, which is not what the pypi
# eclass derives from PN, so the URL is spelled out.
SRC_URI="https://files.pythonhosted.org/packages/source/a/azure-ai-contentsafety/azure-ai-contentsafety-${PV}.tar.gz"
S="${WORKDIR}/azure-ai-contentsafety-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/isodate[${PYTHON_USEDEP}]
	dev-python/azure-core[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.3.0[${PYTHON_USEDEP}]
"
