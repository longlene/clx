# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_P="opentelemetry-python-${PV}"

DESCRIPTION="OpenTelemetry Collector Protobuf over gRPC Exporter"
HOMEPAGE="
	https://pypi.org/project/opentelemetry-exporter-otlp-proto-grpc/
"
SRC_URI="https://github.com/open-telemetry/opentelemetry-python/archive/refs/tags/v${PV}.tar.gz -> ${MY_P}.gh.tar.gz"

S="${WORKDIR}"/${MY_P}/exporter/${PN}

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# tests require opentelemetry-test-utils, which is not packaged
RESTRICT="test"

# Upstream's grpcio floor is 1.66.2 for Python 3.13 and 1.75.1 for 3.14+.
RDEPEND="
	>=dev-python/googleapis-common-protos-1.57[${PYTHON_USEDEP}]
	>=dev-python/grpcio-1.75.1[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-api-${PV}[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-proto-${PV}[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-sdk-${PV}[${PYTHON_USEDEP}]
	>=dev-python/opentelemetry-exporter-otlp-proto-common-${PV}[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-exporter-otlp-common-0.66_beta2[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.6.0[${PYTHON_USEDEP}]
"
