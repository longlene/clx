# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	ahash@0.8.12
	aho-corasick@1.1.4
	alloc-no-stdlib@2.0.4
	alloc-stdlib@0.2.4
	android_system_properties@0.1.5
	anes@0.1.6
	anstream@0.6.21
	anstream@1.0.0
	anstyle-parse@0.2.7
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.13
	anyhow@1.0.102
	arc-swap@1.9.0
	arrayref@0.3.9
	arrayvec@0.7.6
	async-io@2.6.0
	async-openai-macros@0.1.1
	async-openai@0.33.1
	async-trait@0.1.89
	asynchronous-codec@0.7.0
	asynk-strim-attr-macro@0.1.0
	asynk-strim-attr@0.1.0
	asynk-strim@0.1.5
	atomic-waker@1.1.2
	auto_enums@0.8.9
	auto_impl@1.3.0
	autocfg@1.5.0
	axum-core@0.5.6
	axum@0.8.8
	backoff@0.4.0
	base64@0.13.1
	base64@0.22.1
	base64@0.23.1
	beef@0.5.2
	bit-set@0.5.3
	bit-set@0.8.0
	bit-vec@0.6.3
	bit-vec@0.8.0
	bitflags@2.11.0
	blake3@1.8.5
	block-buffer@0.10.4
	brotli-decompressor@5.0.3
	brotli@8.0.4
	bs58@0.5.1
	bstr@1.12.1
	bumpalo@3.20.2
	bytemuck@1.25.0
	bytemuck_derive@1.10.2
	byteorder-lite@0.1.0
	byteorder@1.5.0
	bytes@1.12.0
	cast@0.3.0
	castaway@0.2.4
	cc@1.2.56
	cfg-if@1.0.4
	chacha20@0.10.2
	chrono@0.4.44
	ciborium-io@0.2.2
	ciborium-ll@0.2.2
	ciborium@0.2.2
	clap@4.5.60
	clap_builder@4.5.60
	clap_derive@4.5.55
	clap_lex@1.0.0
	color_quant@1.1.0
	colorchoice@1.0.4
	compact_str@0.9.0
	concurrent-queue@2.5.0
	console@0.16.2
	const-random-macro@0.1.16
	const-random@0.1.18
	constant_time_eq@0.4.2
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-foundation@0.9.4
	cpufeatures@0.2.17
	cpufeatures@0.3.0
	crc32fast@1.5.0
	criterion-plot@0.5.0
	criterion@0.5.1
	crossbeam-deque@0.8.6
	crossbeam-epoch@0.9.18
	crossbeam-queue@0.3.12
	crossbeam-utils@0.8.21
	crunchy@0.2.4
	crypto-common@0.1.7
	daachorse@1.0.0
	darling@0.20.11
	darling@0.23.0
	darling_core@0.20.11
	darling_core@0.23.0
	darling_macro@0.20.11
	darling_macro@0.23.0
	dary_heap@0.3.8
	deranged@0.5.8
	derive_builder@0.20.2
	derive_builder_core@0.20.2
	derive_builder_macro@0.20.2
	derive_more-impl@1.0.0
	derive_more@1.0.0
	derive_utils@0.15.1
	digest@0.10.7
	dirs-sys@0.5.0
	dirs@6.0.0
	displaydoc@0.2.5
	dissimilar@1.0.11
	document-features@0.2.12
	dtoa@1.0.11
	dyn-clone@1.0.20
	easy-ext@1.0.3
	educe@0.6.0
	either@1.15.0
	encode_unicode@1.0.0
	encoding_rs@0.8.35
	enum-as-inner@0.7.0
	enum-ordinalize-derive@4.3.2
	enum-ordinalize@4.3.2
	env_filter@1.0.1
	env_logger@0.11.10
	equivalent@1.0.2
	errno@0.3.14
	esaxx-rs@0.1.10
	eventsource-stream@0.2.3
	expect-test@1.5.1
	extended@0.1.0
	fancy-regex@0.13.0
	fancy-regex@0.17.0
	fast_image_resize@6.0.0
	fastokens@0.2.1
	fastrand@2.3.0
	fax@0.2.6
	fax_derive@0.2.0
	fdeflate@0.3.7
	find-msvc-tools@0.1.9
	fixedbitset@0.5.7
	flate2@1.1.9
	fnv@1.0.7
	foldhash@0.1.5
	foreign-types-shared@0.1.1
	foreign-types@0.3.2
	form_urlencoded@1.2.2
	fslock@0.2.1
	futures-channel@0.3.32
	futures-core@0.3.32
	futures-executor@0.3.32
	futures-io@0.3.32
	futures-lite@2.6.1
	futures-macro@0.3.32
	futures-sink@0.3.32
	futures-task@0.3.32
	futures-timer@3.0.3
	futures-util@0.3.32
	futures@0.3.32
	generic-array@0.14.7
	getopts@0.2.24
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.2
	gif@0.14.2
	h2@0.4.15
	half@2.7.1
	hashbrown@0.12.3
	hashbrown@0.14.5
	hashbrown@0.15.5
	hashbrown@0.16.1
	hashbrown@0.17.1
	heck@0.5.0
	hermit-abi@0.5.2
	hex@0.4.3
	hf-hub@0.5.0
	hmac@0.12.1
	http-body-util@0.1.3
	http-body@1.0.1
	http@1.4.0
	httparse@1.10.1
	httpdate@1.0.3
	hyper-rustls@0.27.7
	hyper-timeout@0.5.2
	hyper-tls@0.6.0
	hyper-util@0.1.20
	hyper@1.10.1
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	icu_collections@2.1.1
	icu_locale_core@2.1.1
	icu_normalizer@2.1.1
	icu_normalizer_data@2.1.1
	icu_properties@2.1.2
	icu_properties_data@2.1.2
	icu_provider@2.1.1
	id-arena@2.3.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.1
	image-webp@0.2.4
	image@0.25.10
	indexmap@1.9.3
	indexmap@2.13.0
	indicatif@0.18.4
	instant@0.1.13
	ipnet@2.12.0
	iri-string@0.7.10
	is-macro@0.3.7
	is-terminal@0.4.17
	is_terminal_polyfill@1.70.2
	itertools@0.10.5
	itertools@0.11.0
	itertools@0.14.0
	itoa@1.0.17
	jiff-static@0.2.23
	jiff-tzdb-platform@0.1.3
	jiff-tzdb@0.1.8
	jiff@0.2.23
	jobserver@0.1.34
	js-sys@0.3.91
	lalrpop-util@0.20.2
	lazy_static@1.5.0
	leb128fmt@0.1.0
	libc@0.2.183
	libloading@0.8.9
	libm@0.2.16
	libmimalloc-sys@0.1.49
	libredox@0.1.14
	linux-raw-sys@0.12.1
	litemap@0.8.1
	litrs@1.0.0
	lock_api@0.4.14
	log@0.4.29
	logos-codegen@0.15.1
	logos-codegen@0.16.1
	logos-derive@0.15.1
	logos-derive@0.16.1
	logos@0.15.1
	logos@0.16.1
	lz4_flex@0.14.0
	macro_rules_attribute-proc_macro@0.2.2
	macro_rules_attribute@0.2.2
	malachite-base@0.4.22
	malachite-bigint@0.2.3
	malachite-nz@0.4.22
	malachite-q@0.4.22
	malachite@0.4.22
	matchers@0.2.0
	matchit@0.8.4
	matrixmultiply@0.3.10
	memchr@2.8.0
	memo-map@0.3.3
	miette-derive@7.6.0
	miette@7.6.0
	mimalloc@0.1.52
	mime@0.3.17
	mime_guess@2.0.5
	minijinja-contrib@2.24.0
	minijinja@2.24.0
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	mio@1.2.1
	monostate-impl@0.1.18
	monostate@0.1.18
	moxcms@0.8.1
	multimap@0.10.1
	native-tls@0.2.18
	ndarray@0.17.2
	nom@7.1.3
	nu-ansi-term@0.50.3
	num-bigint@0.5.1
	num-complex@0.4.6
	num-conv@0.2.0
	num-integer@0.1.46
	num-traits@0.2.19
	num_cpus@1.17.0
	num_threads@0.1.7
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	onig@6.5.1
	onig_sys@69.9.1
	oorandom@11.1.5
	openai-protocol@1.6.0
	openssl-macros@0.1.1
	openssl-probe@0.2.1
	openssl-src@300.5.5+3.5.5
	openssl-sys@0.9.117
	openssl@0.10.81
	option-ext@0.2.0
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	parquet@59.2.0
	paste@1.0.15
	pcre2-sys@0.2.10
	pcre2@0.2.11
	percent-encoding@2.3.2
	petgraph@0.8.3
	phf@0.11.3
	phf_codegen@0.11.3
	phf_generator@0.11.3
	phf_shared@0.11.3
	pin-project-internal@1.1.11
	pin-project-lite@0.2.17
	pin-project@1.1.11
	pkg-config@0.3.32
	plotters-backend@0.3.7
	plotters-svg@0.3.7
	plotters@0.3.7
	png@0.18.1
	polling@3.11.0
	portable-atomic-util@0.2.6
	portable-atomic@1.13.1
	potential_utf@0.1.4
	powerfmt@0.2.0
	ppv-lite86@0.2.21
	prettyplease@0.2.37
	primal-check@0.3.4
	proc-macro-crate@3.5.0
	proc-macro-error-attr2@2.0.0
	proc-macro-error2@2.0.1
	proc-macro2@1.0.106
	prometheus-client-derive-encode@0.5.0
	prometheus-client@0.24.0
	prost-build@0.14.3
	prost-derive@0.14.3
	prost-reflect@0.16.5
	prost-types@0.14.3
	prost@0.14.3
	protox-parse@0.9.0
	protox@0.9.1
	pulldown-cmark-to-cmark@22.0.0
	pulldown-cmark@0.13.3
	pxfm@0.1.29
	quick-error@2.0.1
	quote@1.0.45
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.3
	rand@0.8.6
	rand@0.9.5
	rand_chacha@0.3.1
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.6.4
	rand_core@0.9.5
	rand_distr@0.5.1
	rawpointer@0.2.1
	rayon-cond@0.4.0
	rayon-core@1.13.0
	rayon@1.12.0
	redox_syscall@0.5.18
	redox_users@0.5.2
	ref-cast-impl@1.0.25
	ref-cast@1.0.25
	regex-automata@0.4.14
	regex-lite@0.1.9
	regex-syntax@0.8.10
	regex@1.12.3
	reqwest-eventsource@0.6.0
	reqwest@0.12.28
	reqwest@0.13.4
	ring@0.17.14
	riptoken@0.3.0
	rlimit@0.11.0
	rmp-serde@1.3.1
	rmp@0.8.15
	rmpv@1.3.1
	rustc-hash@1.1.0
	rustc-hash@2.1.1
	rustc_version@0.4.1
	rustfft@6.4.1
	rustix@1.1.4
	rustls-pki-types@1.14.1
	rustls-webpki@0.103.15
	rustls@0.23.45
	rustpython-ast@0.4.0
	rustpython-parser-core@0.4.0
	rustpython-parser-vendored@0.4.0
	rustpython-parser@0.4.0
	rustversion@1.0.22
	ryu@1.0.23
	saa@5.6.2
	same-file@1.0.6
	scc@2.4.0
	scc@3.8.8
	schannel@0.1.29
	schemars@0.8.22
	schemars@0.9.0
	schemars@1.2.1
	schemars_derive@0.8.22
	scopeguard@1.2.0
	sdd@3.0.10
	sdd@4.8.11
	secrecy@0.10.3
	security-framework-sys@2.17.0
	security-framework@3.7.0
	semver@1.0.27
	seq-macro@0.3.6
	serde-json-fmt@0.1.0
	serde@1.0.228
	serde_bytes@0.11.19
	serde_core@1.0.228
	serde_default@0.2.0
	serde_derive@1.0.228
	serde_derive_internals@0.29.1
	serde_json@1.0.149
	serde_path_to_error@0.1.20
	serde_repr@0.1.20
	serde_tuple@1.1.3
	serde_tuple_macros@1.1.3
	serde_urlencoded@0.7.1
	serde_with@3.22.0
	serde_with_macros@3.22.0
	serial_test@3.4.0
	serial_test_derive@3.4.0
	sha2@0.10.9
	sharded-slab@0.1.7
	shlex@1.3.0
	signal-hook-registry@1.4.8
	simd-adler32@0.3.8
	siphasher@1.0.2
	slab@0.4.12
	smallvec@1.15.1
	smartstring@1.0.1
	snap@1.1.2
	socket2@0.6.3
	spm_precompiled@0.1.4
	stable_deref_trait@1.2.1
	static_assertions@1.1.0
	strength_reduce@0.2.4
	strsim@0.11.1
	strum@0.27.2
	strum_macros@0.27.2
	subenum@1.1.3
	subtle@2.6.1
	symphonia-bundle-flac@0.6.0
	symphonia-bundle-mp3@0.6.0
	symphonia-codec-aac@0.6.0
	symphonia-codec-adpcm@0.6.0
	symphonia-codec-alac@0.6.0
	symphonia-codec-pcm@0.6.0
	symphonia-codec-vorbis@0.6.0
	symphonia-common@0.6.0
	symphonia-core@0.6.0
	symphonia-format-caf@0.6.0
	symphonia-format-isomp4@0.6.0
	symphonia-format-mkv@0.6.0
	symphonia-format-ogg@0.6.0
	symphonia-format-riff@0.6.0
	symphonia-metadata@0.6.0
	symphonia@0.6.0
	syn@1.0.109
	syn@2.0.117
	sync_wrapper@1.0.2
	synstructure@0.13.2
	system-configuration-sys@0.6.0
	system-configuration@0.7.0
	task-local@0.1.1
	tekken@0.2.0
	tempfile@3.27.0
	thiserror-ext-derive@0.3.0
	thiserror-ext@0.3.0
	thiserror-impl@1.0.69
	thiserror-impl@2.0.18
	thiserror@1.0.69
	thiserror@2.0.18
	thread_local@1.1.9
	tiff@0.11.3
	tiktoken-rs@0.9.1
	time-core@0.1.8
	time-macros@0.2.27
	time@0.3.47
	tiny-keccak@2.0.2
	tinystr@0.8.2
	tinytemplate@1.2.1
	tinyvec@1.13.3
	tls-listener@0.11.2
	tokenizers@0.22.2
	tokio-macros@2.7.0
	tokio-native-tls@0.3.1
	tokio-openssl@0.6.5
	tokio-rustls@0.26.4
	tokio-stream@0.1.18
	tokio-tungstenite@0.28.0
	tokio-util@0.7.18
	tokio@1.52.3
	toml_datetime@1.1.1+spec-1.1.0
	toml_edit@0.25.11+spec-1.1.0
	toml_parser@1.1.2+spec-1.1.0
	tonic-build@0.14.6
	tonic-health@0.14.6
	tonic-prost-build@0.14.6
	tonic-prost@0.14.6
	tonic@0.14.6
	tool-parser@1.2.0
	tower-http@0.6.8
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-futures@0.2.5
	tracing-log@0.2.0
	tracing-subscriber@0.3.22
	tracing@0.1.44
	trait-set@0.3.0
	transpose@0.2.3
	try-lock@0.2.5
	tungstenite@0.28.0
	twox-hash@2.1.3
	typenum@1.19.0
	unic-char-property@0.9.0
	unic-char-range@0.9.0
	unic-common@0.9.0
	unic-emoji-char@0.9.0
	unic-ucd-ident@0.9.0
	unic-ucd-version@0.9.0
	unicase@2.9.0
	unicode-ident@1.0.24
	unicode-normalization-alignments@0.1.12
	unicode-segmentation@1.13.1
	unicode-width@0.1.14
	unicode-width@0.2.2
	unicode-xid@0.2.6
	unicode_categories@0.1.1
	unicode_names2@1.3.0
	unicode_names2_generator@1.3.0
	unit-prefix@0.5.2
	untrusted@0.9.0
	url@2.5.8
	utf-8@0.7.6
	utf16_iter@1.0.5
	utf8_iter@1.0.4
	utf8parse@0.2.2
	uuid@1.22.0
	validator@0.20.0
	validator_derive@0.20.0
	valuable@0.1.1
	vcpkg@0.2.15
	version_check@0.9.5
	walkdir@2.5.0
	want@0.3.1
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.2+wasi-0.2.9
	wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
	wasm-bindgen-futures@0.4.64
	wasm-bindgen-macro-support@0.2.114
	wasm-bindgen-macro@0.2.114
	wasm-bindgen-shared@0.2.114
	wasm-bindgen@0.2.114
	wasm-encoder@0.244.0
	wasm-metadata@0.244.0
	wasm-streams@0.4.2
	wasm-streams@0.5.0
	wasmparser@0.244.0
	web-sys@0.3.91
	web-time@1.1.0
	weezl@0.1.12
	win_uds@0.2.2
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-core@0.62.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-registry@0.6.1
	windows-result@0.4.1
	windows-strings@0.5.1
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
	winnow@1.0.2
	wit-bindgen-core@0.51.0
	wit-bindgen-rust-macro@0.51.0
	wit-bindgen-rust@0.51.0
	wit-bindgen@0.51.0
	wit-component@0.244.0
	wit-parser@0.244.0
	write16@1.0.0
	writeable@0.6.2
	xgrammar-structural-tag@0.4.1+xgrammar.0.2.8.9778737
	yoke-derive@0.8.1
	yoke@0.8.1
	zerocopy-derive@0.8.42
	zerocopy@0.8.42
	zerofrom-derive@0.1.6
	zerofrom@0.1.6
	zeroize@1.8.2
	zerotrie@0.2.3
	zerovec-derive@0.11.2
	zerovec@0.11.5
	zmij@1.0.21
	zstd-safe@7.2.4
	zstd-sys@2.0.16+zstd.1.5.7
	zstd@0.13.3
	zune-core@0.5.3
	zune-jpeg@0.5.15
"

declare -A GIT_CRATES=(
	[llm-multimodal]='https://github.com/smg-project/llm-multimodal;1b6197354e498b1dfb6e2647b2c68e4d11eaf5b5;llm-multimodal-%commit%'
	[oss-harmony]='https://github.com/oss-harmony/harmony;76e849426cc092f84509e31a17027755f67d662a;harmony-%commit%'
	[zeromq]='https://github.com/zeromq/zmq.rs;67dcba97559ebe8e8206dab753710d8b9cb07591;zmq.rs-%commit%'
)

DISTUTILS_EXT=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

RUST_MIN_VER="1.95"

inherit cargo distutils-r1

FLASH_ATTENTION_COMMIT="b273a02621d3c94bc747df67204f591b67f38fae"
# cmake/external_projects/flashmla.cmake asks for e2afa5fd8c220fbd05fe03fc24c9d5e6424641b,
# which vllm-project/FlashMLA does not publish (GitHub: "No commit found for SHA"), so
# this stays on the last fetchable commit; override with FLASH_MLA_SRC_DIR as usual.
FLASHMLA_COMMIT="0eee43b12f034b657133cf2afca6a72ebb6efccf"
TRITON_PV="3.5.1"
DEEPGEMM_COMMIT="0820030756945b2daec208e8e8255268360f337d"
QUTLASS_COMMIT="e74319e3405ce6d71965732880f5dc1f52371f64"
FLASHKDA_COMMIT="17a037d98da546deb4591e967cf961a43c034d8b"
FLASHKDA_CUTLASS_COMMIT="5c149f52a436782210263fb2f19b354443a61c6a"
MSA_COMMIT="968061ab16cb14991a5c7d4c0e8eabf531be0dcf"
MSA_CUTLASS_COMMIT="eb61c911471867a5fd2466bfd8f29306cea6ebf8"
TML_FA4_COMMIT="75765e76a9c2c012c1f6ecd64577eb646eb4d303"
DEEPSELECT_COMMIT="d96d33afe1fab0d6066da49cdc91e64c2bee65ea"
DEEPSELECT_CUTLASS_COMMIT="ae6bccf341fb4410241f696ba06873023d5ce4ed"

DESCRIPTION="A high-throughput and memory-efficient inference and serving engine for LLMs"
HOMEPAGE="
	https://docs.vllm.ai/
	https://pypi.org/project/vllm/
"
SRC_URI="
	https://github.com/vllm-project/vllm/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/vllm-project/flash-attention/archive/${FLASH_ATTENTION_COMMIT}.tar.gz
		-> flash-attention-${FLASH_ATTENTION_COMMIT}.gh.tar.gz
	https://github.com/vllm-project/FlashMLA/archive/${FLASHMLA_COMMIT}.tar.gz -> flashmla-${FLASHMLA_COMMIT}.tar.gz
	https://github.com/triton-lang/triton/archive/refs/tags/v${TRITON_PV}.tar.gz -> triton-${TRITON_PV}.gh.tar.gz
	https://github.com/vllm-project/DeepGEMM/archive/${DEEPGEMM_COMMIT}.tar.gz -> DeepGEMM-${DEEPGEMM_COMMIT}.tar.gz
	https://github.com/IST-DASLab/qutlass/archive/${QUTLASS_COMMIT}.tar.gz -> qutlass-${QUTLASS_COMMIT}.tar.gz
	https://github.com/vllm-project/FlashKDA/archive/${FLASHKDA_COMMIT}.tar.gz -> FlashKDA-${FLASHKDA_COMMIT}.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${FLASHKDA_CUTLASS_COMMIT}.tar.gz
		-> flashkda-cutlass-${FLASHKDA_CUTLASS_COMMIT}.tar.gz
	https://github.com/vllm-project/MSA/archive/${MSA_COMMIT}.tar.gz -> MSA-${MSA_COMMIT}.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${MSA_CUTLASS_COMMIT}.tar.gz -> msa-cutlass-${MSA_CUTLASS_COMMIT}.tar.gz
	https://github.com/vllm-project/tml-fa4/archive/${TML_FA4_COMMIT}.tar.gz -> tml-fa4-${TML_FA4_COMMIT}.tar.gz
	https://github.com/vllm-project/DeepSelect/archive/${DEEPSELECT_COMMIT}.tar.gz
		-> DeepSelect-${DEEPSELECT_COMMIT}.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${DEEPSELECT_CUTLASS_COMMIT}.tar.gz
		-> deepselect-cutlass-${DEEPSELECT_CUTLASS_COMMIT}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="Apache-2.0"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD-2 BSD CC0-1.0 ISC LGPL-3 MIT MPL-2.0 MPL-2.0
	Unicode-3.0 Unicode-DFS-2016 Unlicense ZLIB
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+cuda rocm"
REQUIRED_USE="|| ( cuda rocm )"

# Upper bounds from requirements/common.txt are deliberately not enforced:
# upstream caps transformers < 5.21.0 and mcp < 3.0.0 while this overlay
# carries sci-ml/transformers-5.22.1, and pinning here would downgrade it for
# every consumer of that atom. The same holds for upstream's exact pins on
# xgrammar (==0.2.8) and numba (==0.65.0), which the tree does not carry yet.
RDEPEND="
	>=sci-ml/transformers-5.16.1[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-1.31.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchvision-0.29.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchaudio-2.11.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.14.0[cuda?,rocm?,${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/xgrammar-0.2.7[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/compressed-tensors-0.17.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/outlines-core-0.2.14[${PYTHON_SINGLE_USEDEP}]
	cuda? (
		>=dev-libs/cutlass-4.7.1
		dev-util/nvidia-cuda-toolkit:=
	)
	dev-libs/openssl:0=
	$(python_gen_cond_dep '
		sci-ml/sentencepiece[python(-),${PYTHON_USEDEP}]
		>=dev-python/tiktoken-0.6.0[${PYTHON_USEDEP}]
		dev-python/regex[${PYTHON_USEDEP}]
		dev-python/cachetools[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		>=dev-python/requests-2.33.0[${PYTHON_USEDEP}]
		>=dev-python/certifi-2026.10.19[${PYTHON_USEDEP}]
		>=dev-python/multidict-6.9.1[${PYTHON_USEDEP}]
		>=dev-python/orjson-3.11.6[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		dev-python/blake3[${PYTHON_USEDEP}]
		dev-python/py-cpuinfo[${PYTHON_USEDEP}]
		>=dev-python/protobuf-5.29.6[${PYTHON_USEDEP}]
		>=dev-python/fastapi-0.133.0[${PYTHON_USEDEP}]
		>=dev-python/starlette-1.0.1[${PYTHON_USEDEP}]
		>=dev-python/aiohttp-3.14.4[${PYTHON_USEDEP}]
		>=dev-python/openai-2.25.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.12.0[${PYTHON_USEDEP}]
		>=dev-python/prometheus-client-0.18.0[${PYTHON_USEDEP}]
		>=dev-python/pillow-13.0.0[${PYTHON_USEDEP}]
		>=dev-python/prometheus-fastapi-instrumentator-8.0.0[${PYTHON_USEDEP}]
		>=sci-ml/lm-format-enforcer-0.11.3[${PYTHON_USEDEP}]
		>=sci-ml/llguidance-1.7.0[${PYTHON_USEDEP}]
		>=sci-ml/safetensors-0.6.2[${PYTHON_USEDEP}]
		dev-python/diskcache[${PYTHON_USEDEP}]
		>=dev-python/lark-1.2.2[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.10[${PYTHON_USEDEP}]
		>=dev-python/filelock-3.20.3[${PYTHON_USEDEP}]
		dev-python/partial-json-parser[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-4.23.0[${PYTHON_USEDEP}]
		>=dev-python/pyzmq-25.0.0[${PYTHON_USEDEP}]
		dev-python/msgspec[${PYTHON_USEDEP}]
		>=dev-python/mistral-common-1.11.6[${PYTHON_USEDEP}]
		>=media-libs/opencv-4.13.0[python,${PYTHON_USEDEP}]
		dev-python/numba[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		>=dev-python/six-1.16.0[${PYTHON_USEDEP}]
		dev-python/einops[${PYTHON_USEDEP}]
		>=dev-python/depyf-0.20.0[${PYTHON_USEDEP}]
		dev-python/cloudpickle[${PYTHON_USEDEP}]
		dev-python/watchfiles[${PYTHON_USEDEP}]
		dev-python/python-json-logger[${PYTHON_USEDEP}]
		dev-python/ninja[${PYTHON_USEDEP}]
		dev-python/pybase64[${PYTHON_USEDEP}]
		dev-python/cbor2[${PYTHON_USEDEP}]
		dev-python/ijson[${PYTHON_USEDEP}]
		dev-python/setproctitle[${PYTHON_USEDEP}]
		>=dev-python/anthropic-0.71.0[${PYTHON_USEDEP}]
		>=dev-python/oss-harmony-0.0.11[${PYTHON_USEDEP}]
		>=dev-python/mcp-2.2.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-sdk-1.27.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-api-1.27.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-exporter-otlp-1.27.0[${PYTHON_USEDEP}]
		>=dev-python/opentelemetry-semantic-conventions-ai-0.4.1[${PYTHON_USEDEP}]
		>=dev-python/model-hosting-container-standards-0.1.14[${PYTHON_USEDEP}]
		>=sci-ml/tokenizers-0.23.2[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	>=dev-build/cmake-3.26.1
	dev-build/ninja
	virtual/pkgconfig
	$(python_gen_cond_dep '
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/jinja2[${PYTHON_USEDEP}]
		dev-python/setuptools-scm[${PYTHON_USEDEP}]
		dev-python/setuptools-rust[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"

export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}

src_prepare() {
	eapply \
		"${FILESDIR}"/system-cutlass-0.33.0.patch \
		"${FILESDIR}"/system-openssl.patch
	pushd "${WORKDIR}"/flash-attention-${FLASH_ATTENTION_COMMIT} || die
	eapply "${FILESDIR}"/flash-attention-python314-compat.patch
	eapply "${FILESDIR}"/flash-attention-cutlass4-compat.patch
	popd || die

	# FlashKDA's cutlass submodule isn't included in a GitHub archive
	# tarball; drop the separately-fetched cutlass source into place.
	rmdir "${WORKDIR}"/FlashKDA-${FLASHKDA_COMMIT}/cutlass 2>/dev/null
	mv "${WORKDIR}"/cutlass-${FLASHKDA_CUTLASS_COMMIT} \
		"${WORKDIR}"/FlashKDA-${FLASHKDA_COMMIT}/cutlass || die

	# Same story for MSA's python/fmha_sm100/cutlass submodule.
	rmdir "${WORKDIR}"/MSA-${MSA_COMMIT}/python/fmha_sm100/cutlass 2>/dev/null
	mv "${WORKDIR}"/cutlass-${MSA_CUTLASS_COMMIT} \
		"${WORKDIR}"/MSA-${MSA_COMMIT}/python/fmha_sm100/cutlass || die

	# Same story for DeepSelect's csrc/3rdparty/cutlass submodule.
	rmdir "${WORKDIR}"/DeepSelect-${DEEPSELECT_COMMIT}/csrc/3rdparty/cutlass 2>/dev/null
	mv "${WORKDIR}"/cutlass-${DEEPSELECT_CUTLASS_COMMIT} \
		"${WORKDIR}"/DeepSelect-${DEEPSELECT_COMMIT}/csrc/3rdparty/cutlass || die

	distutils-r1_src_prepare
}

src_configure() {
	local target_device="cpu"
	if use cuda ; then
		target_device="cuda"
	elif use rocm ; then
		target_device="rocm"
	fi
	export VLLM_TARGET_DEVICE="${target_device}"
	export VLLM_FLASH_ATTN_SRC_DIR="${WORKDIR}"/flash-attention-${FLASH_ATTENTION_COMMIT}
	export FLASH_MLA_SRC_DIR="${WORKDIR}"/FlashMLA-${FLASHMLA_COMMIT}
	export TRITON_KERNELS_SRC_DIR="${WORKDIR}"/triton-${TRITON_PV}/python/triton_kernels/triton_kernels
	export DEEPGEMM_SRC_DIR="${WORKDIR}"/DeepGEMM-${DEEPGEMM_COMMIT}
	export QUTLASS_SRC_DIR="${WORKDIR}"/qutlass-${QUTLASS_COMMIT}
	export FLASH_KDA_SRC_DIR="${WORKDIR}"/FlashKDA-${FLASHKDA_COMMIT}
	export FMHA_SM100_SRC_DIR="${WORKDIR}"/MSA-${MSA_COMMIT}
	export TML_FA4_SRC_DIR="${WORKDIR}"/tml-fa4-${TML_FA4_COMMIT}
	export DEEPSELECT_SRC_DIR="${WORKDIR}"/DeepSelect-${DEEPSELECT_COMMIT}
	export CMAKE_ARGS="-DMKL_THREADING=gnu_thread"
	distutils-r1_src_configure
}
