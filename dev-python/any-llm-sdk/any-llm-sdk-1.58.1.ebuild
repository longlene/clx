# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Talk to any LLM provider through one interface"
HOMEPAGE="
	https://docs.mozilla.ai/any-llm/
	https://github.com/mozilla-ai/any-llm/
	https://github.com/mozilla-ai/any-llm/issues/
	https://pypi.org/project/any-llm-sdk/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="azure azureanthropic bedrock cerebras cohere fireworks gemini groq lmstudio mistral ollama otari platform sagemaker sarvam tinfoil together typesafe vertexai vertexaianthropic watsonx xai"

# `voyage` is not offered: dev-python/voyageai pulls langchain-core ->
# langsmith -> dev-python/orjson, masked by ::gentoo since 2026-12-10 (RCE,
# bug 988247).
# extra not offered: all: dev-only or author-omitted
# extra not offered: huggingface: needs single-impl sci-ml/huggingface_hub

RDEPEND="
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/openai[${PYTHON_USEDEP}]
	dev-python/openresponses-types[${PYTHON_USEDEP}]
	dev-python/anthropic[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.5.0[${PYTHON_USEDEP}]
	azure? (
		dev-python/azure-ai-inference[${PYTHON_USEDEP}]
	)
	azureanthropic? (
		dev-python/anthropic[${PYTHON_USEDEP}]
	)
	bedrock? (
		dev-python/boto3[${PYTHON_USEDEP}]
	)
	cerebras? (
		>=dev-python/cerebras-cloud-sdk-1.23.0[${PYTHON_USEDEP}]
	)
	cohere? (
		>=dev-python/cohere-7.0.5[${PYTHON_USEDEP}]
	)
	fireworks? (
		>=dev-python/fireworks-ai-1.2.0[${PYTHON_USEDEP}]
	)
	gemini? (
		>=dev-python/google-genai-2.17.0[${PYTHON_USEDEP}]
		dev-python/google-cloud-storage[${PYTHON_USEDEP}]
	)
	groq? (
		>=dev-python/groq-0.26.0[${PYTHON_USEDEP}]
	)
	lmstudio? (
		>=dev-python/lmstudio-1.5.0[${PYTHON_USEDEP}]
	)
	mistral? (
		>=dev-python/mistralai-2.4.2[${PYTHON_USEDEP}]
	)
	ollama? (
		>=dev-python/ollama-0.6.0[${PYTHON_USEDEP}]
	)
	otari? (
		dev-python/otari[${PYTHON_USEDEP}]
	)
	platform? (
		>=dev-python/any-llm-platform-client-0.3.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-sdk-1.30.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-exporter-otlp-proto-http-1.30.0[${PYTHON_USEDEP}]
	)
	sagemaker? (
		dev-python/boto3[${PYTHON_USEDEP}]
	)
	sarvam? (
		dev-python/sarvamai[${PYTHON_USEDEP}]
	)
	tinfoil? (
		dev-python/tinfoil[${PYTHON_USEDEP}]
	)
	together? (
		dev-python/together[${PYTHON_USEDEP}]
	)
	typesafe? (
		dev-python/typesafe-sdk[${PYTHON_USEDEP}]
	)
	vertexai? (
		>=dev-python/google-genai-1.70.0[${PYTHON_USEDEP}]
		dev-python/google-cloud-storage[${PYTHON_USEDEP}]
	)
	vertexaianthropic? (
		dev-python/anthropic[vertex,${PYTHON_USEDEP}]
	)
	watsonx? (
		dev-python/ibm-watsonx-ai[${PYTHON_USEDEP}]
	)
	xai? (
		>=dev-python/xai-sdk-1.6.0[${PYTHON_USEDEP}]
	)
"
