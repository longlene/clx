# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..15} )

inherit python-single-r1

MY_PN="otari"
DESCRIPTION="Self-hosted OpenAI-compatible AI gateway in front of many providers"
HOMEPAGE="
	https://github.com/mozilla-ai/otari
	https://mozilla-ai.github.io/otari/
"
# The gateway is the root project of the otari monorepo.  The distfile is named
# after the repo tag so that dev-python/any-search and dev-python/any-fetch,
# which live in the same tree, share the single download.
SRC_URI="https://github.com/mozilla-ai/otari/archive/refs/tags/v${PV}.tar.gz -> ${MY_PN}-${PV}.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="boxd fsspec kms metrics ocr redis s3"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# Upstream's own `[all]` on any-llm-sdk is spelled out here as the concrete
# provider set this overlay can offer.  Two of upstream's are left out:
# `huggingface`, because that extra pulls sci-ml/huggingface_hub, a
# single-impl package, into what is otherwise a multi-impl SDK tree; and
# `voyage`, because dev-python/voyageai pulls langchain-core -> langsmith ->
# dev-python/orjson, which ::gentoo has had masked since 2026-12-10 for an
# RCE (bug 988247).
#
# The `e2b` extra of the gateway is not offered: it needs dev-python/e2b>=2.57
# (this tree has 2.9.1) and that line pulls protobuf-py, connectrpc, pyqwest
# and e2b-dockerfile-utils, none of them packaged here yet.
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/any-guardrail-0.7.7[azure-content-safety,bedrock,openai,watsonx,${PYTHON_USEDEP}]
		>=dev-python/any-llm-sdk-1.58.1[azure,azureanthropic,bedrock,cerebras,cohere,fireworks,gemini,groq,lmstudio,mistral,ollama,otari,platform,sagemaker,sarvam,tinfoil,together,typesafe,vertexai,vertexaianthropic,watsonx,xai,${PYTHON_USEDEP}]
		>=dev-python/any-fetch-0.5.1[${PYTHON_USEDEP}]
		>=dev-python/any-search-0.12.2[${PYTHON_USEDEP}]
		>=dev-python/aiosqlite-0.19[${PYTHON_USEDEP}]
		>=dev-python/alembic-1.13[${PYTHON_USEDEP}]
		>=dev-python/apron-auth-0.24[${PYTHON_USEDEP}]
		>=dev-python/asyncpg-0.32[${PYTHON_USEDEP}]
		>=dev-python/bcrypt-5[${PYTHON_USEDEP}]
		>=dev-python/click-8.1[${PYTHON_USEDEP}]
		>=dev-python/cryptography-50[${PYTHON_USEDEP}]
		>=dev-python/dnspython-2.9.2[${PYTHON_USEDEP}]
		>=dev-python/fastapi-0.153[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.28.1[${PYTHON_USEDEP}]
		>=dev-python/httpx2-2.13.1[${PYTHON_USEDEP}]
		>=dev-python/idna-3.10[${PYTHON_USEDEP}]
		>=dev-python/maxminddb-3[${PYTHON_USEDEP}]
		>=dev-python/mcp-2.3.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-api-1.45.2[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-proto-1.39.1[${PYTHON_USEDEP}]
		>=dev-python/otari-cli-0.73[${PYTHON_USEDEP}]
		>=dev-python/pillow-13[${PYTHON_USEDEP}]
		>=dev-python/pydantic-settings-2.16.1[${PYTHON_USEDEP}]
		>=dev-python/pypdfium2-4.30[${PYTHON_USEDEP}]
		>=dev-python/psycopg2-2.9.9[${PYTHON_USEDEP}]
		>=dev-python/python-dotenv-1.0[${PYTHON_USEDEP}]
		>=dev-python/python-multipart-0.0.31[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-6.0[${PYTHON_USEDEP}]
		>=dev-python/greenlet-3[${PYTHON_USEDEP}]
		>=dev-python/httptools-0.8[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-2.1.6[${PYTHON_USEDEP}]
		>=dev-python/watchfiles-0.20[${PYTHON_USEDEP}]
		>=dev-python/websockets-13[${PYTHON_USEDEP}]
		>=dev-python/sqlmodel-0.0.24[${PYTHON_USEDEP}]
		>=dev-python/uvicorn-0.54[${PYTHON_USEDEP}]
		boxd? ( >=dev-python/boxd-0.3.7[${PYTHON_USEDEP}] )
		fsspec? ( >=dev-python/fsspec-2026.6.0[${PYTHON_USEDEP}] )
		kms? ( >=dev-python/boto3-1.42[${PYTHON_USEDEP}] )
		metrics? ( >=dev-python/prometheus-client-0.20[${PYTHON_USEDEP}] )
		ocr? (
			>=dev-python/numpy-2.5.4[${PYTHON_USEDEP}]
			>=sci-ml/rapidocr-onnxruntime-1.3[${PYTHON_USEDEP}]
		)
		redis? ( >=dev-python/redis-5.0.1[${PYTHON_USEDEP}] )
		s3? ( >=dev-python/boto3-1.43.115[${PYTHON_USEDEP}] )
	')
"

# sqlalchemy's asyncio extra is an optfeature on greenlet in ::gentoo and
# uvicorn[standard] is not a USE flag here at all, so both are expanded into
# the packages they really name.
#
# The dashboard bundle (src/gateway/static/dashboard) is not in the archive:
# upstream builds it with pnpm (`make dashboard`), and this tree has no pnpm.
# Without it the gateway serves its tutorial page instead of the dashboard,
# which is upstream's documented degradation (gateway/dashboard.py).
#
# Nothing is compiled, so no build system is inherited.  The tree goes in
# /opt/otari verbatim because gateway/core/database.py finds its migrations at
# Path(gateway/core/database.py).parents[3]/alembic, and the upstream container
# runs the project as an editable install of exactly this layout; an install
# into site-packages would look for /usr/lib/alembic.

src_install() {
	insinto /opt/otari
	doins -r src alembic alembic.ini

	# The gateway reads config.yml from its working directory, or the same
	# YAML from OTARI_CONFIG_YAML / OTARI_CONFIG_B64.
	insinto /etc/otari
	doins config.example.yml

	einstalldocs
	dodoc LICENSE ARCHITECTURE.md DOMAINS.md CHANGELOG.md README.zh-CN.md

	python_optimize "${ED}/opt/otari/src"

	# gateway/cli.py has no console script of its own (the `otari` command
	# belongs to dev-python/otari-cli, the laptop-side CLI), so `otari-server`
	# is the entry point for the server process.  VERSION is what
	# gateway/version.py reports; upstream injects it the same way in its
	# container build.
	cat > "${T}/otari-server" <<EOF
#!/bin/sh
# Otari gateway server.  Configuration: copy /etc/otari/config.example.yml, or use the
# OTARI_CONFIG_YAML / OTARI_CONFIG_B64 environment variables; run
# "otari-server serve --help" for the command line.
VERSION="${PV}"
PYTHONPATH="/opt/otari/src\${PYTHONPATH:+:\${PYTHONPATH}}"
export VERSION PYTHONPATH
exec ${EPYTHON} -m gateway.cli "\$@"
EOF
	dobin "${T}/otari-server"
}
