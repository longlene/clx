# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake vcs-snapshot

# v${PV} stable releases ship no UI bundle of their own; the release's
# nightly-tag.txt asset points at the nightly build whose UI to use.
# https://github.com/ggml-org/llama.cpp/releases/download/v${PV}/nightly-tag.txt
MY_UI_TAG="b13368"

# The ggml release this llama.cpp pairs with: the copy vendored under ggml/ in the
# tarball declares it (ggml/CMakeLists.txt, GGML_VERSION_*).
GGML_PV="1.3.0"

DESCRIPTION="Port of Facebook's LLaMA model in C/C++"
HOMEPAGE="https://github.com/ggml-org/llama.cpp"
SRC_URI="
	https://github.com/ggml-org/llama.cpp/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/ggml-org/llama.cpp/releases/download/${MY_UI_TAG}/llama-${MY_UI_TAG}-ui.tar.gz
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="ssl test"
RESTRICT="!test? ( test )"

# sci-ml/ggml is sub-slotted by its own version (SLOT="0/${PV}"), and llama.cpp
# is linked against its shared libraries, so the subslot has to propagate here
# to force a rebuild whenever ggml is bumped.
DEPEND="
	>=sci-ml/ggml-${GGML_PV}:=
	ssl? ( dev-libs/openssl )
"
RDEPEND="${DEPEND}"

src_prepare() {
	cmake_src_prepare

	# The server always embeds a web UI: ui/apps/chat runs scripts/ui-assets.cmake,
	# which prefers a prebuilt tree in ui/apps/chat/dist and would otherwise either
	# run an npm build (LLAMA_BUILD_UI) or download one from a Hugging Face bucket
	# (LLAMA_USE_PREBUILT_UI, on by default). Seed it from the release's UI build
	# so the embed comes from a fetched, digested distfile.
	local ui_dist="${S}/ui/apps/chat/dist"
	mkdir -p "${ui_dist}"
	cp -r "${WORKDIR}/llama-${MY_UI_TAG}-ui"/. "${ui_dist}/" || die
}

src_configure() {
	local mycmakeargs=(
		-DLLAMA_USE_SYSTEM_GGML=ON
		-DLLAMA_BUILD_TESTS=$(usex test)
		-DLLAMA_OPENSSL=$(usex ssl)
		-DLLAMA_USE_PREBUILT_UI=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	newinitd "${FILESDIR}"/llama-server.initd llama-server
	newconfd "${FILESDIR}"/llama-server.confd llama-server
}
