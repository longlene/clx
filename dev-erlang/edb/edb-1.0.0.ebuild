# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit rebar3

DESCRIPTION="The next-generation debugger for Erlang"
HOMEPAGE="https://github.com/WhatsApp/edb"
SRC_URI="https://github.com/WhatsApp/edb/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="${DEPEND}"

src_prepare() {
	default
	# 1.0.0 is an umbrella project (apps/edb, apps/edb_core); the eclass only
	# rewrites src/${PN}.app.src, so set both versions here
	sed -i "s/{vsn, git}/{vsn, \"${PV}\"}/" apps/*/src/*.app.src || die
	rm -f rebar.lock || die
	# project plugins (erlfmt from hex, the local prepare_edb_tests) are
	# development tools and cannot be fetched with HEX_OFFLINE=true
	sed -i '/^{project_plugins,/,/^\]}.$/d' rebar.config || die
	sed -i '/^{project_plugin_dirs,/d' rebar.config || die
}

src_compile() {
	erebar3 escriptize
}

src_install() {
	dobin _build/default/bin/edb
	einstalldocs
}
