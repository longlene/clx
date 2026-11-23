# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Pure python AMQP 0.9.1 asynchronous client library"
HOMEPAGE="https://github.com/mosquito/aiormq"
SRC_URI="https://github.com/mosquito/aiormq/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/pamqp-5.0.0[${PYTHON_USEDEP}]
	<dev-python/pamqp-6.0.0[${PYTHON_USEDEP}]
	dev-python/yarl[${PYTHON_USEDEP}]
"

# The upstream suite drives a live RabbitMQ broker (docker compose).
RESTRICT="test"
