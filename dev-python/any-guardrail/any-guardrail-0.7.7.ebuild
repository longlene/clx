# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Guardrail checks for LLM inputs and outputs through one interface"
HOMEPAGE="
	https://docs.mozilla.ai/any-guardrail/
	https://github.com/mozilla-ai/any-guardrail/
	https://github.com/mozilla-ai/any-guardrail/issues/
	https://pypi.org/project/any-guardrail/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="azure-content-safety bedrock openai watsonx"

# extra not offered: all: dev-only or author-omitted
# extra not offered: encoderfile: dev-only or author-omitted
# extra not offered: flowjudge: dev-only or author-omitted
# extra not offered: gliner: dev-only or author-omitted
# extra not offered: huggingface: dev-only or author-omitted
# extra not offered: lettucedetect: dev-only or author-omitted
# extra not offered: llamafile: dev-only or author-omitted
# extra not offered: onnx: dev-only or author-omitted

RDEPEND="
	>=dev-python/any-llm-sdk-1.7.0[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	>=dev-python/requests-2.31.0[${PYTHON_USEDEP}]
	azure-content-safety? (
		>=dev-python/azure-ai-contentsafety-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/pathvalidate-3.3.1[${PYTHON_USEDEP}]
	)
	bedrock? (
		>=dev-python/boto3-1.39.0[${PYTHON_USEDEP}]
	)
	openai? (
		>=dev-python/openai-1.99.3[${PYTHON_USEDEP}]
	)
	watsonx? (
		>=dev-python/ibm-watsonx-ai-1.3.0[${PYTHON_USEDEP}]
	)
"
