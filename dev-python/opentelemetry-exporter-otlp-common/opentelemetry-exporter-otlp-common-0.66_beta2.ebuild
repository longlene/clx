# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# Released with the opentelemetry-python 1.45.2 core; the packages of that
# release train other than the core carry a 0.x beta version of their own.
OTEL_PV="1.45.2"
MY_P="opentelemetry-python-${OTEL_PV}"

DESCRIPTION="OpenTelemetry OTLP export utilities"
HOMEPAGE="
	https://pypi.org/project/opentelemetry-exporter-otlp-common/
"
SRC_URI="https://github.com/open-telemetry/opentelemetry-python/archive/refs/tags/v${OTEL_PV}.tar.gz -> ${MY_P}.gh.tar.gz"

S="${WORKDIR}"/${MY_P}/exporter/${PN}

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# tests require opentelemetry-test-utils, which is not packaged
RESTRICT="test"

RDEPEND="
	>=dev-python/opentelemetry-sdk-${OTEL_PV}[${PYTHON_USEDEP}]
"
