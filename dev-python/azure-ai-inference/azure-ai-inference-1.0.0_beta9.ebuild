# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

# PyPI spells the pre-release "1.0.0b9"; Portage versions only know alpha/beta/
# pre/rc/p, so PV carries _beta9 and the distfile name comes from MY_PV.
MY_PV="1.0.0b9"

DESCRIPTION="Microsoft Azure AI Inference Client Library for Python"
HOMEPAGE="
	https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/ai/azure-ai-inference/
	https://pypi.org/project/azure-ai-inference/
"

SRC_URI="$(pypi_sdist_url "azure-ai-inference" "${MY_PV}")"
S="${WORKDIR}/azure_ai_inference-${MY_PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="prompts"

# extra not offered: opentelemetry: not packaged here (dev-python/azure-core-tracing-opentelemetry)

RDEPEND="
	>=dev-python/isodate-0.6.1[${PYTHON_USEDEP}]
	>=dev-python/azure-core-1.30.0[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.6.0[${PYTHON_USEDEP}]
	prompts? (
		dev-python/pyyaml[${PYTHON_USEDEP}]
	)
"
