# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Framework-agnostic runtime for continuously improving agents"
HOMEPAGE="https://github.com/Human-Agent-Society/reef"
SRC_URI="https://github.com/Human-Agent-Society/reef/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/reef-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# the upstream extras, one USE flag each; the optional "slime" extra is not
# offered because it pins THUDM/slime to a git commit and expects the
# CUDA-matched torch/SGLang/Megatron stack of the slimerl/slime image
IUSE="e2b opentelemetry postgres sglang tinker vllm wandb"
# the suite drives nested bubblewrap jails (tests/sandbox), Harbor task
# sandboxes and live inference endpoints
RESTRICT="test"

# huggingface_hub and Harbor are single-impl, which makes this package one too
RDEPEND="
	>=sci-ml/harbor-0.20[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/harbor-0.21[${PYTHON_SINGLE_USEDEP}]
	sci-ml/huggingface_hub[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/aiohttp-3.14[${PYTHON_USEDEP}]
		>=dev-python/alembic-1.13[${PYTHON_USEDEP}]
		<dev-python/alembic-2[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		>=dev-python/reef-client-0.2.0[${PYTHON_USEDEP}]
		>=dev-python/reef-eval-0.1.1[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-2.0[${PYTHON_USEDEP}]
		<dev-python/sqlalchemy-3[${PYTHON_USEDEP}]
		dev-python/tomli-w[${PYTHON_USEDEP}]
		e2b? (
			>=dev-python/connectrpc-0.11.1[${PYTHON_USEDEP}]
			<dev-python/connectrpc-0.13[${PYTHON_USEDEP}]
			>=dev-python/e2b-2.46[${PYTHON_USEDEP}]
		)
		opentelemetry? (
			>=dev-python/opentelemetry-exporter-otlp-proto-http-1.25[${PYTHON_USEDEP}]
			>=dev-python/opentelemetry-sdk-1.25[${PYTHON_USEDEP}]
		)
		postgres? (
			>=dev-python/psycopg-3.1[${PYTHON_USEDEP}]
			<dev-python/psycopg-4[${PYTHON_USEDEP}]
		)
		sglang? (
			dev-python/httpx[${PYTHON_USEDEP}]
			dev-python/psutil[${PYTHON_USEDEP}]
			dev-python/ray[${PYTHON_USEDEP}]
			dev-python/requests[${PYTHON_USEDEP}]
			>=sci-ml/sglang-router-0.3.2[${PYTHON_USEDEP}]
		)
		tinker? (
			dev-python/jinja2[${PYTHON_USEDEP}]
			dev-python/tinker[${PYTHON_USEDEP}]
			dev-python/tinker-cookbook[${PYTHON_USEDEP}]
		)
		vllm? (
			dev-python/httpx[${PYTHON_USEDEP}]
			dev-python/psutil[${PYTHON_USEDEP}]
			dev-python/ray[${PYTHON_USEDEP}]
			dev-python/requests[${PYTHON_USEDEP}]
		)
		wandb? ( >=dev-python/wandb-0.29.0[${PYTHON_USEDEP}] )
	')
"

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
		dev-python/setuptools-scm[${PYTHON_USEDEP}]
	')
"

src_prepare() {
	# the release archive carries no .git metadata for setuptools-scm
	export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
	distutils-r1_src_prepare
}
