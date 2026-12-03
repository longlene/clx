# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	ahash@0.8.12
	aho-corasick@1.1.4
	allocator-api2@0.2.21
	anstream@0.6.21
	anstyle-parse@0.2.7
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.13
	anyhow@1.0.101
	arbitrary@1.4.2
	async-trait@0.1.89
	auto_impl@1.3.0
	autocfg@1.5.0
	base64@0.22.1
	bit-set@0.8.0
	bit-vec@0.8.0
	bitflags@1.3.2
	bitflags@2.11.0
	block-buffer@0.10.4
	bumpalo@3.20.2
	bytes@1.11.1
	cc@1.2.56
	cfg-if@1.0.4
	clap@4.5.59
	clap_builder@4.5.59
	clap_derive@4.5.55
	clap_lex@1.0.0
	codespan-reporting@0.11.1
	colorchoice@1.0.4
	cpufeatures@0.2.17
	cranelift-assembler-x64-meta@0.129.2
	cranelift-assembler-x64@0.129.2
	cranelift-bforest@0.129.2
	cranelift-bitset@0.129.2
	cranelift-codegen-meta@0.129.2
	cranelift-codegen-shared@0.129.2
	cranelift-codegen@0.129.2
	cranelift-control@0.129.2
	cranelift-entity@0.129.2
	cranelift-frontend@0.129.2
	cranelift-isle@0.129.2
	cranelift-module@0.129.2
	cranelift-native@0.129.2
	cranelift-object@0.129.2
	cranelift-srcgen@0.129.2
	crc32fast@1.5.0
	crossbeam-channel@0.5.15
	crossbeam-deque@0.8.6
	crossbeam-epoch@0.9.18
	crossbeam-queue@0.3.12
	crossbeam-utils@0.8.21
	crypto-common@0.1.7
	dashmap@5.5.3
	dashmap@6.1.0
	deranged@0.5.8
	digest@0.10.7
	displaydoc@0.2.5
	equivalent@1.0.2
	errno@0.3.14
	fastrand@2.3.0
	filetime@0.2.27
	find-msvc-tools@0.1.9
	flate2@1.1.9
	fnv@1.0.7
	foldhash@0.1.5
	form_urlencoded@1.2.2
	futures-channel@0.3.32
	futures-core@0.3.32
	futures-io@0.3.32
	futures-macro@0.3.32
	futures-sink@0.3.32
	futures-task@0.3.32
	futures-util@0.3.32
	futures@0.3.32
	generic-array@0.14.7
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.2
	gimli@0.33.0
	hashbrown@0.14.5
	hashbrown@0.15.5
	hashbrown@0.16.1
	heck@0.5.0
	hermit-abi@0.5.2
	httparse@1.10.1
	icu_collections@2.1.1
	icu_locale_core@2.1.1
	icu_normalizer@2.1.1
	icu_normalizer_data@2.1.1
	icu_properties@2.1.2
	icu_properties_data@2.1.2
	icu_provider@2.1.1
	id-arena@2.3.0
	idna@1.1.0
	idna_adapter@1.2.1
	indexmap@2.13.0
	is_terminal_polyfill@1.70.2
	itoa@1.0.18
	leb128fmt@0.1.0
	libc@0.2.182
	libm@0.2.16
	libredox@0.1.25
	linux-raw-sys@0.12.1
	litemap@0.8.1
	lock_api@0.4.14
	log@0.4.29
	logos-codegen@0.16.1
	logos-derive@0.16.1
	logos@0.16.1
	lsp-types@0.94.1
	md-5@0.10.6
	memchr@2.8.0
	miniz_oxide@0.8.9
	mio@1.1.1
	num-bigint@0.4.6
	num-conv@0.2.1
	num-integer@0.1.46
	num-traits@0.2.19
	num_cpus@1.17.0
	object@0.37.3
	once_cell@1.21.3
	once_cell_polyfill@1.70.2
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	paste@1.0.15
	percent-encoding@2.3.2
	pin-project-internal@1.1.11
	pin-project-lite@0.2.17
	pin-project@1.1.11
	plain@0.2.3
	potential_utf@0.1.4
	powerfmt@0.2.0
	ppv-lite86@0.2.21
	prettyplease@0.2.37
	proc-macro2@1.0.106
	proptest@1.11.0
	quick-error@1.2.3
	quote@1.0.44
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.9.3
	rand_chacha@0.9.0
	rand_core@0.9.5
	rand_xorshift@0.4.0
	redox_syscall@0.5.18
	redox_syscall@0.9.5
	regalloc2@0.13.5
	regex-automata@0.4.14
	regex-syntax@0.8.9
	ring@0.17.14
	rustc-hash@2.1.1
	rustix@1.1.4
	rustls-pki-types@1.14.0
	rustls-webpki@0.103.10
	rustls@0.23.37
	rusty-fork@0.3.1
	ryu@1.0.23
	scopeguard@1.2.0
	semver@1.0.28
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.149
	serde_repr@0.1.20
	serde_spanned@0.6.9
	sha1@0.10.7
	sha2@0.10.9
	shlex@1.3.0
	simd-adler32@0.3.8
	slab@0.4.12
	smallvec@1.15.1
	stable_deref_trait@1.2.1
	string-interner@0.17.0
	strsim@0.11.1
	subtle@2.6.1
	syn@2.0.116
	synstructure@0.13.2
	tar@0.4.45
	target-lexicon@0.13.5
	tempfile@3.27.0
	termcolor@1.4.1
	thiserror-impl@2.0.18
	thiserror@2.0.18
	time-core@0.1.8
	time@0.3.47
	tinystr@0.8.2
	tokio-macros@2.6.1
	tokio-util@0.7.18
	tokio@1.50.0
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
	typenum@1.19.0
	unarray@0.1.4
	unicode-ident@1.0.24
	unicode-segmentation@1.13.3
	unicode-width@0.1.14
	unicode-xid@0.2.6
	untrusted@0.9.0
	ureq@2.12.1
	url@2.5.8
	utf8_iter@1.0.4
	utf8parse@0.2.2
	version_check@0.9.5
	wait-timeout@0.2.1
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
	wasm-encoder@0.244.0
	wasm-metadata@0.244.0
	wasmparser@0.244.0
	wasmtime-internal-core@42.0.2
	webpki-roots@0.26.11
	webpki-roots@1.0.6
	winapi-util@0.1.11
	windows-link@0.2.1
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@0.7.14
	wit-bindgen-core@0.51.0
	wit-bindgen-rust-macro@0.51.0
	wit-bindgen-rust@0.51.0
	wit-bindgen@0.51.0
	wit-bindgen@0.57.1
	wit-component@0.244.0
	wit-parser@0.244.0
	writeable@0.6.2
	xattr@1.6.1
	yoke-derive@0.8.1
	yoke@0.8.1
	zerocopy-derive@0.8.39
	zerocopy@0.8.39
	zerofrom-derive@0.1.6
	zerofrom@0.1.6
	zeroize@1.8.2
	zerotrie@0.2.3
	zerovec-derive@0.11.2
	zerovec@0.11.5
	zlib-rs@0.6.8
	zmij@1.0.21
"

# nera-runtime pins tikv-jemallocator to a git revision rather than a release,
# and that repository keeps jemalloc as a submodule -- the archive of it leaves
# jemalloc-sys/jemalloc empty, so the pinned jemalloc source (its
# `git describe` is exactly 5.4.0) is fetched next to it. The crate does ship
# the generated configure script, so no autoconf is needed.
JEMALLOCATOR_COMMIT="9d6e381a16267eb2ec63e96dc4f33d843f92eb62"
JEMALLOC_PV="5.4.0"

declare -A GIT_CRATES=(
	[tikv-jemalloc-ctl]="https://github.com/tikv/jemallocator;${JEMALLOCATOR_COMMIT};jemallocator-%commit%/jemalloc-ctl"
	[tikv-jemalloc-sys]="https://github.com/tikv/jemallocator;${JEMALLOCATOR_COMMIT};jemallocator-%commit%/jemalloc-sys"
	[tikv-jemallocator]="https://github.com/tikv/jemallocator;${JEMALLOCATOR_COMMIT};jemallocator-%commit%/jemallocator"
)

inherit cargo

DESCRIPTION="Erlang-to-native compiler producing standalone binaries, no BEAM"
HOMEPAGE="https://github.com/processone/nera"
SRC_URI="
	https://github.com/processone/nera/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/jemalloc/jemalloc/releases/download/${JEMALLOC_PV}/jemalloc-${JEMALLOC_PV}.tar.bz2
	${CARGO_CRATE_URIS}
"

# Apache-2.0: nera itself; the rest is the union of the crate licenses
LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD CDLA-Permissive-2.0 ISC MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# nera links the executables it compiles by running $CC (falling back to cc),
# and `nera deps` fetches project dependencies over git. jemalloc, ring and
# zlib-rs are all built from source, so nothing else is needed.
RDEPEND="
	dev-vcs/git
	|| ( sys-devel/gcc llvm-core/clang )
"

src_unpack() {
	# Unpacks every non-.crate distfile, the jemalloc release included.
	cargo_src_unpack

	# Move that release into the submodule directory jemallocator lacks.
	local submodule="${WORKDIR}/jemallocator-${JEMALLOCATOR_COMMIT}/jemalloc-sys/jemalloc"
	rmdir "${submodule}" || die "${submodule} is not an empty directory"
	mv jemalloc-${JEMALLOC_PV} "${submodule}" || die
}

src_compile() {
	# crates/nera's build script gzips target/<profile>/libnera_runtime.a
	# (produced by nera-runtime's staticlib) into the compiler binary, and
	# falls back to embedding nothing when the archive is not there yet -- so
	# build the runtime before the workspace.
	cargo_src_compile -p nera-runtime
	cargo_src_compile
}

src_install() {
	cargo_src_install --path crates/nera

	einstalldocs
	dodoc COMPATIBILITY.md FEATURES.md
	# einstalldocs does not pick up the top-level LICENSE here
	dodoc LICENSE
}
