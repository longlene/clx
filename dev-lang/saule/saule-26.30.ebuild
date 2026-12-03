# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# edition 2024 plus let-chains in the workspace sources
RUST_MIN_VERSION="1.88"

CRATES="
	addr2line@0.25.1
	adler2@2.0.1
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	async-trait@0.1.89
	auto_impl@1.3.0
	backtrace-ext@0.2.1
	backtrace@0.3.76
	bitflags@1.3.2
	bitflags@2.11.1
	bumpalo@3.20.3
	bytes@1.11.1
	cfg-if@1.0.4
	clap@4.6.4
	clap_builder@4.6.2
	clap_derive@4.6.4
	clap_lex@1.1.0
	colorchoice@1.0.5
	crossbeam-utils@0.8.21
	dashmap@5.5.3
	dashmap@6.2.1
	displaydoc@0.2.6
	equivalent@1.0.2
	errno@0.3.14
	form_urlencoded@1.2.2
	futures-channel@0.3.32
	futures-core@0.3.32
	futures-io@0.3.32
	futures-macro@0.3.32
	futures-sink@0.3.32
	futures-task@0.3.32
	futures-util@0.3.32
	futures@0.3.32
	gimli@0.32.3
	hashbrown@0.14.5
	hashbrown@0.17.1
	heck@0.5.0
	httparse@1.10.1
	icu_collections@2.2.0
	icu_locale_core@2.2.0
	icu_normalizer@2.2.0
	icu_normalizer_data@2.2.0
	icu_properties@2.2.0
	icu_properties_data@2.2.0
	icu_provider@2.2.0
	idna@1.1.0
	idna_adapter@1.2.2
	indexmap@2.14.0
	is_ci@1.2.0
	is_terminal_polyfill@1.70.2
	itoa@1.0.18
	js-sys@0.3.99
	libc@0.2.186
	libloading@0.8.9
	linux-raw-sys@0.12.1
	litemap@0.8.2
	lock_api@0.4.14
	lsp-types@0.94.1
	memchr@2.8.0
	miette-derive@7.6.0
	miette@7.6.0
	miniz_oxide@0.8.9
	object@0.37.3
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	owo-colors@4.3.0
	parking_lot_core@0.9.12
	percent-encoding@2.3.2
	pin-project-internal@1.1.13
	pin-project-lite@0.2.17
	pin-project@1.1.13
	potential_utf@0.1.5
	proc-macro2@1.0.106
	quote@1.0.45
	redox_syscall@0.5.18
	rustc-demangle@0.1.27
	rustix@1.1.4
	rustversion@1.0.22
	scopeguard@1.2.0
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.150
	serde_repr@0.1.20
	serde_spanned@0.6.9
	slab@0.4.12
	smallvec@1.15.1
	stable_deref_trait@1.2.1
	strsim@0.11.1
	supports-color@3.0.2
	supports-hyperlinks@3.2.0
	supports-unicode@3.0.0
	syn@2.0.117
	syn@3.0.3
	synstructure@0.13.2
	terminal_size@0.4.4
	textwrap@0.16.2
	thiserror-impl@2.0.18
	thiserror@2.0.18
	tinystr@0.8.3
	tokio-macros@2.7.0
	tokio-util@0.7.18
	tokio@1.54.1
	toml@0.8.23
	toml_datetime@0.6.11
	toml_edit@0.22.27
	toml_write@0.1.2
	tower-layer@0.3.3
	tower-lsp-macros@0.9.0
	tower-lsp@0.20.0
	tower-service@0.3.3
	tower@0.4.13
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	unicode-ident@1.0.24
	unicode-linebreak@0.1.5
	unicode-width@0.1.14
	unicode-width@0.2.2
	url@2.5.8
	utf8_iter@1.0.4
	utf8parse@0.2.2
	wasm-bindgen-macro-support@0.2.122
	wasm-bindgen-macro@0.2.122
	wasm-bindgen-shared@0.2.122
	wasm-bindgen@0.2.122
	windows-link@0.2.1
	windows-sys@0.61.2
	winnow@0.7.15
	writeable@0.6.3
	yoke-derive@0.8.2
	yoke@0.8.2
	zerofrom-derive@0.1.7
	zerofrom@0.1.8
	zerotrie@0.2.4
	zerovec-derive@0.11.3
	zerovec@0.11.6
	zmij@1.0.21
"

inherit cargo

DESCRIPTION="Statically typed, class-oriented scripting language with Lua-like simplicity"
HOMEPAGE="https://lauriszz123.github.io/saule/"
SRC_URI="
	https://github.com/lauriszz123/saule/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

# MIT: the toolchain itself; the rest is the union of the crate licenses
LICENSE="MIT Apache-2.0 ISC Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# crates/saule-version/build.rs bakes the version into the binaries: without
# git or $SAULE_VERSION it reports the placeholder `26.0-dev`, so hand it the
# real one. It must be identical in compile and install or `cargo install`
# re-runs the build script and relinks the whole tree.
src_compile() {
	local -x SAULE_VERSION="${PV}"
	cargo_src_compile
}

src_install() {
	local -x SAULE_VERSION="${PV}"
	cargo_src_install --path crates/saule-cli
	cargo_src_install --path crates/saule-lsp

	einstalldocs
	dodoc LANGUAGE.md DOCS.md
	# einstalldocs does not pick up the top-level LICENSE here
	dodoc LICENSE
}

src_test() {
	local -x SAULE_VERSION="${PV}"
	cargo_src_test
}
