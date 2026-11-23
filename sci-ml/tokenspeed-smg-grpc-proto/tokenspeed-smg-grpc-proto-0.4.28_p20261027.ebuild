# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="SMG gRPC proto definitions for SGLang, vLLM, TRT-LLM, and MLX"
HOMEPAGE="https://github.com/lightseekorg/smg https://pypi.org/project/tokenspeed-smg-grpc-proto/"
SRC_URI="https://files.pythonhosted.org/packages/04/65/2b88ad7b08a73580dc83f8d3825dde1b823c53a947905e9fd6104bef5c16/tokenspeed_smg_grpc_proto-0.4.28.post20261027.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/tokenspeed_smg_grpc_proto-${PV/_p/.post}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="$(python_gen_cond_dep '
	>=dev-python/grpcio-1.78.0[${PYTHON_USEDEP}]
	>=dev-python/protobuf-5.26.0[${PYTHON_USEDEP}]
')"

BDEPEND="$(python_gen_cond_dep '
	>=dev-python/grpcio-tools-1.78.0[${PYTHON_USEDEP}]
')"
