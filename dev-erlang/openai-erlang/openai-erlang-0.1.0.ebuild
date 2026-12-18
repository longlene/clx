# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit rebar3

DESCRIPTION="OpenAI API SDK for Erlang/OTP with streaming, tool calling, audio, images"
HOMEPAGE="https://github.com/scalicon/openai-erlang"
SRC_URI="https://github.com/scalicon/openai-erlang/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# the Common Test suites drive a local cowboy/ranch HTTPS fixture fetched by the
# rebar3 test profile
RESTRICT="test"

RDEPEND="${RDEPEND}
	>=dev-erlang/gun-2.8.0
"

# the OTP application inside is called openai, not openai-erlang
REBAR_APP_SRC="src/openai.app.src"

src_prepare() {
	rebar3_src_prepare
	# project_plugins (erlfmt, rebar3_hex) are development tools and cannot be
	# fetched with HEX_OFFLINE=true
	sed -i '/^{project_plugins,/,/^\]}.$/d' rebar.config || die
}

src_install() {
	pushd "${S}/_build/${REBAR_PROFILE}" >/dev/null || die
	rebar3_install_lib lib/openai || die
	popd >/dev/null || die
	einstalldocs
}
