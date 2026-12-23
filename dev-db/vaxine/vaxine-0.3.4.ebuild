# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit rebar3

DESCRIPTION="A planet scale, highly available, transactional database (AntidoteDB fork)"
HOMEPAGE="https://www.antidotedb.eu"
SRC_URI="https://github.com/electric-sql/vaxine/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~x86"

DEPEND="
	dev-lang/erlang
	dev-lang/elixir
"
RDEPEND="${DEPEND}"
RESTRICT="test"

src_prepare() {
	default
	# Dev tooling plugins (format/lint/coveralls/eqwalizer) fail to load on
	# modern rebar3 and are only loaded at compile time, aborting the build.
	sed -i '/{project_plugins,/,/^}\]\./d' rebar.config || die
	# OTP 29 deprecates `case catch ...`; rebar3's prod profile (used by
	# `rebar3 release`) defaults to warnings-as-errors, so the prometheus
	# dependency aborts on that warning. Silence it project-wide.
	sed -i 's/^{erl_opts, \[debug_info\]}\./{erl_opts, [debug_info, nowarn_deprecated_catch]}./' \
		rebar.config || die
	# OTP 29 deprecates `case catch ...`; the prometheus dep dies on that
	# warning-as-error. overrides/erl_opts do not reach deps, but the
	# compiler honours this env var for every module.
	export ERL_COMPILER_OPTIONS='[nowarn_deprecated_catch]'
	# OTP 27 made `maybe` a reserved word; the vendored pb datatype module
	# declares a `maybe/1` type. Rename it.
	sed -i 's/\bmaybe(/option(/g' apps/antidotec_pb/src/antidotec_datatype.erl || die
}

src_compile() {
	# No relx release spec ships in this snapshot, so `rebar3 release`
	# (the eclass default) is not possible; build the OTP apps instead.
	# prometheus_process_collector's c_src/Makefile shells out to `erl` for
	# the NIF include dirs; that returns nothing under the sandbox. Give the
	# paths directly (its variables are ?= overridable).
	export ERTS_INCLUDE_DIR="$(echo /usr/$(get_libdir)/erlang/erts-*/include)"
	export ERL_INTERFACE_INCLUDE_DIR="$(echo /usr/$(get_libdir)/erlang/lib/erl_interface-*/include)"
	export ERL_INTERFACE_LIB_DIR="$(echo /usr/$(get_libdir)/erlang/lib/erl_interface-*/lib)"
	# The repo ships a 2023-vintage rebar3 escript (pre-OTP-29 beams);
	# Makefile prefers ./rebar3, point it at the system one.
	rebar3 compile
}

src_install() {
	# The project is a multi-app release (antidote-family apps live under
	# apps/ and get linked into _build/default/lib). Install each app.
	local app
	for app in antidote antidote_crdt antidote_pb_codec antidote_stats \
		antidotec_pb vectorclock vx_client vx_server; do
		rebar3_install_lib "_build/default/lib/${app}"
	done
	dodoc README.md
}
