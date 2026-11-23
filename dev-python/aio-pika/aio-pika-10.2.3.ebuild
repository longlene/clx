# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="AMQP 0.9 client designed for asyncio and humans"
HOMEPAGE="https://github.com/mosquito/aio-pika"
SRC_URI="https://github.com/mosquito/aio-pika/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/aiormq-7.2.4[${PYTHON_USEDEP}]
	<dev-python/aiormq-8.0.0[${PYTHON_USEDEP}]
	dev-python/yarl[${PYTHON_USEDEP}]
"

# The upstream suite talks to a real RabbitMQ instance (docker compose).
RESTRICT="test"

src_prepare() {
	default

	# The ${PV} tag still declares version = "10.0.0" in pyproject.toml, and
	# aio_pika.__version__ reads that value back through importlib.metadata, so
	# sync it with the tag being installed.
	sed -i -e "s@^version = .*@version = \"${PV}\"@" pyproject.toml || die
}
