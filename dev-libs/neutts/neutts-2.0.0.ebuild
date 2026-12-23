# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# ggml-org/ggml commit pinned by runtime/cmake/ggml.cmake; the build merges
# upstream's own files on top of it, so the system ggml cannot be used.
MY_GGML_COMMIT="d9fe7bff3d2bf4d077e25c654486d02c321734aa"

inherit cmake

DESCRIPTION="On-device text-to-speech engine and CLI from Neuphonic"
HOMEPAGE="https://neuphonic.com"
SRC_URI="
	https://github.com/neuphonic/neutts/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/ggml-org/ggml/archive/${MY_GGML_COMMIT}.tar.gz -> ${P}-ggml.tar.gz
"
S="${WORKDIR}/${P}/runtime"

# NeuTTS Open License v1.0: non-OSI, commercial use capped at $5M annual
# revenue; ggml sources merged into the build are MIT.
LICENSE="NeuTTS-1.0 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

src_configure() {
	local mycmakeargs=(
		-DNEUTTS_GGML_DIR="${WORKDIR}/ggml-${MY_GGML_COMMIT}"
		-DNEUTTS_SHARED=ON
		-DNEUTTS_CLI=ON
		-DNEUTTS_TESTS=OFF
		# Gentoo: no daily usage report (upstream default phones home to
		# Neuphonic); -1 builds the telemetry out entirely.
		-DNEUTTS_TELEMETRY_URL=
		-DNEUTTS_TELEMETRY_DEFAULT=-1
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	# add_executable(neutts-cli) (OUTPUT_NAME neutts) has no install() rule.
	dobin "${BUILD_DIR}"/neutts || die
	dolicense LICENSE
	dodoc README.md THIRD_PARTY_NOTICES.md
}
