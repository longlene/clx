# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	aead@0.6.1
	aes@0.9.4
	ahash@0.8.14
	aho-corasick@1.1.5
	annotate-snippets@0.12.18
	anstyle@1.0.14
	anyhow@1.0.105
	arraydeque@0.5.1
	arrayvec@0.7.8
	asn1-rs-derive@0.6.0
	asn1-rs-impl@0.2.0
	asn1-rs@0.7.2
	async-stream-impl@0.3.6
	async-stream@0.3.6
	async-tungstenite@0.34.1
	atomic-waker@1.1.2
	autocfg@1.5.1
	aws-lc-rs@1.19.0
	aws-lc-sys@0.47.0
	base16ct@1.0.0
	base64@0.22.1
	base64@0.23.1
	base64ct@1.8.3
	bit-vec@0.9.1
	bitflags@2.13.2
	block-buffer@0.10.4
	block-buffer@0.12.1
	bumpalo@3.20.4
	bytemuck@1.25.2
	bytes@1.12.2
	cc@1.11.3
	ccm@0.6.1
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	cipher@0.5.2
	clap@4.6.10
	clap_builder@4.6.10
	clap_derive@4.6.9
	clap_lex@1.1.2
	cmake@0.1.58
	cmov@0.5.4
	combine@4.6.9
	compio-buf@0.8.3
	compio-driver@0.12.5
	compio-executor@0.1.4
	compio-fs@0.12.1
	compio-io@0.10.1
	compio-log@0.2.1
	compio-macros@0.2.2
	compio-net@0.12.5
	compio-quic@0.8.2
	compio-runtime@0.12.6
	compio-send-wrapper@0.7.2
	compio-tls@0.10.0
	compio-ws@0.4.0
	compio@0.19.2
	concurrent-queue@2.5.0
	const-oid@0.10.3
	cookie-factory@0.3.2
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-foundation@0.9.4
	core_detect@1.0.0
	cpubits@0.1.1
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crc-catalog@2.5.0
	crc16@0.4.0
	crc32fast@1.5.6
	crc@3.4.0
	crossbeam-queue@0.3.14
	crossbeam-utils@0.8.23
	crossfire-utils@0.1.1
	crossfire@3.1.23
	crypto-common@0.1.7
	crypto-common@0.2.2
	ctr@0.10.1
	ctutils@0.4.8
	cyper-core@0.9.0
	cyper@0.9.0
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	data-encoding@2.11.1
	der-parser@10.0.0
	der@0.8.3
	der_derive@0.8.0
	deranged@0.5.9
	digest@0.10.7
	digest@0.11.3
	dimpl@0.9.0
	displaydoc@0.2.7
	dunce@1.0.5
	either@1.19.0
	encoding_rs@0.8.44
	encoding_rs_io@0.1.8
	equivalent@1.0.3
	errno@0.3.15
	event-listener@5.4.2
	fastrand@2.5.0
	faststr@0.2.34
	find-msvc-tools@0.1.15
	fixedbitset@0.5.9
	flagset@0.4.7
	flate2@1.1.11
	flume@0.12.0
	fnv@1.0.7
	foldhash@0.1.5
	form_urlencoded@1.2.3
	fs_extra@1.3.0
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-io@0.3.34
	futures-macro@0.3.34
	futures-rustls@0.26.0
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	generator@0.8.12
	generic-array@0.14.7
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.3
	granit-parser@2.2.0
	hashbrown@0.15.5
	hashbrown@0.17.2
	heck@0.5.0
	hermit-abi@0.5.3
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.5.0
	httparse@1.10.1
	hybrid-array@0.4.15
	hyper-util@0.1.21
	hyper@1.13.0
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	indexmap@2.14.2
	inout@0.2.6
	io-uring@0.7.16
	ipnet@2.12.2
	is@0.12.1
	itertools@0.15.0
	itoa@1.0.19
	jni-macros@0.22.4
	jni-sys-macros@0.4.1
	jni-sys@0.4.1
	jni@0.22.4
	jobserver@0.1.35
	js-sys@0.3.107
	lazy_static@1.5.1
	libc@0.2.191
	libmimalloc-sys@0.1.49
	linux-raw-sys@0.12.1
	litemap@0.8.3
	local-event@0.1.3
	lock_api@0.4.14
	lock_api@0.5.0
	log@0.4.35
	logos-codegen@0.16.1
	logos-derive@0.16.1
	logos@0.16.1
	loom@0.7.3
	lru-slab@0.1.3
	matchers@0.2.0
	md-5@0.11.0
	memchr@2.8.3
	miette-derive@7.6.0
	miette@7.6.0
	mimalloc@0.1.52
	mime@0.3.18
	minimal-lexical@0.2.1
	mio@1.2.5
	mod_use@0.2.3
	multimap@0.10.1
	multiversion_no_op@1.0.0
	munge@0.4.7
	munge_macro@0.4.7
	nom@7.1.3
	nom@8.0.0
	nu-ansi-term@0.50.3
	num-bigint@0.4.8
	num-conv@0.2.2
	num-integer@0.1.47
	num-traits@0.2.19
	oid-registry@0.8.1
	once_cell@1.21.4
	openssl-probe@0.2.2
	ordered-float@2.10.1
	parking_lot@0.12.5
	parking_lot@0.13.0
	parking_lot_core@0.10.0
	parking_lot_core@0.9.12
	pastey@0.2.3
	pem-rfc7468@1.0.0
	percent-encoding@2.3.2
	petgraph@0.8.3
	pin-project-lite@0.2.18
	pkcs8@0.11.0
	pkg-config@0.3.34
	pointers@0.3.2
	polling@3.11.0
	potential_utf@0.1.6
	powerfmt@0.2.1
	ppv-lite86@0.2.21
	prettyplease@0.3.0
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	prost-build@0.14.6
	prost-derive@0.14.6
	prost-reflect@0.16.5
	prost-types@0.14.6
	prost@0.14.6
	protox-parse@0.10.0
	protox@0.10.0
	ptr_meta@0.3.2
	ptr_meta_derive@0.3.2
	quinn-proto@0.11.19
	quote@1.0.47
	r-efi@5.3.0
	r-efi@6.0.0
	rancor@0.1.3
	rand@0.10.4
	rand@0.9.5
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.9.5
	rand_pcg@0.10.3
	rcgen@0.14.10
	redis-protocol@6.0.0
	redox_syscall@0.5.18
	redox_syscall@0.9.5
	ref-cast-impl@1.0.27
	ref-cast@1.0.27
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	rend@0.5.4
	ring@0.17.14
	rkyv@0.8.18
	rkyv_derive@0.8.18
	rustc-hash@2.1.3
	rustc_version@0.4.1
	rusticata-macros@4.1.0
	rustix@1.1.6
	rustls-native-certs@0.8.5
	rustls-pki-types@1.16.0
	rustls-platform-verifier-android@0.2.0
	rustls-platform-verifier@0.7.1
	rustls-webpki@0.103.17
	rustls@0.23.46
	rustversion@1.0.23
	ryu@1.0.23
	same-file@1.0.6
	schannel@0.1.30
	scoped-tls@1.0.1
	scopeguard@1.2.0
	sctp-proto@0.10.9
	sec1@0.8.1
	security-framework-sys@2.17.0
	security-framework@3.7.0
	semver@1.0.28
	send_wrapper@0.6.0
	serde-saphyr@2.2.0
	serde-value@0.7.0
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	serde_spanned@1.1.3
	serde_urlencoded@0.7.1
	sha1@0.10.7
	sha1@0.11.0
	sharded-slab@0.1.7
	shlex@2.0.1
	signature@3.0.0
	simd_cesu8@1.2.0
	simdutf8@0.1.5
	slab@0.4.12
	slotmap@1.1.1
	smallvec@1.16.6
	snmalloc-rs@0.7.6
	snmalloc-sys@0.7.6
	socket2@0.6.5
	sockudo-ws@3.1.1
	sonic-number@0.1.3
	sonic-rs@0.5.12
	sonic-simd@0.1.4
	spin@0.9.9
	spki@0.8.1
	stable_deref_trait@1.2.1
	str0m-aws-lc-rs@0.7.0
	str0m-proto@0.8.0
	str0m@0.26.0
	strsim@0.11.1
	subtle@2.6.1
	syn@2.0.119
	syn@3.0.10
	synchrony@0.1.9
	synstructure@0.13.2
	synstructure@0.14.0
	system-configuration-sys@0.6.0
	system-configuration@0.7.0
	tempfile@3.27.0
	thin-cell@0.2.1
	thiserror-impl@2.0.21
	thiserror@2.0.21
	thread_local@1.1.10
	tikv-jemalloc-sys@0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8
	tikv-jemallocator@0.7.0
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	tinyvec@1.13.3
	tokio@1.54.1
	toml@1.2.3+spec-1.1.0
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.21+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	toml_writer@1.2.0+spec-1.1.0
	tower-service@0.3.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-log@0.2.0
	tracing-serde@0.2.0
	tracing-subscriber@0.3.23
	tracing@0.1.44
	try-lock@0.2.5
	tungstenite@0.29.0
	typenum@1.20.1
	unicode-ident@1.0.27
	unicode-width@0.1.14
	unicode-width@0.2.3
	untrusted@0.7.1
	untrusted@0.9.0
	url@2.5.9
	utf8_iter@1.1.0
	utf_types@1.0.0
	uuid@1.29.3
	valuable@0.1.1
	version_check@0.9.5
	walkdir@2.5.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	web-time@1.1.0
	webpki-root-certs@1.0.12
	widestring@1.2.1
	winapi-util@0.1.11
	windows-core@0.100.0
	windows-implement@0.100.0
	windows-interface@0.100.0
	windows-link@0.100.0
	windows-link@0.2.1
	windows-registry@0.6.1
	windows-result@0.100.0
	windows-result@0.4.1
	windows-strings@0.100.0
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
	winnow@1.0.5
	wit-bindgen@0.57.1
	writeable@0.6.4
	x509-cert@0.3.1
	x509-parser@0.18.1
	yasna@0.6.0
	yoke-derive@0.8.4
	yoke@0.8.4
	zerocopy-derive@0.8.66
	zerocopy@0.8.66
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.2
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zlib-rs@0.6.9
	zmij@1.0.23
"

inherit cargo systemd

DESCRIPTION="LiveKit-compatible WebRTC SFU on io_uring with thread-per-core runtimes"
HOMEPAGE="https://crabkit.sockudo.io https://github.com/sockudo/crabkit"
SRC_URI="
	https://github.com/sockudo/crabkit/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="Apache-2.0 BSD CDLA-Permissive-2.0 ISC MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="jemalloc snmalloc systemd test"
# main.rs guards the three #[global_allocator] definitions so that exactly one
# allocator is compiled in; upstream's default (and the default here) is
# mimalloc.
REQUIRED_USE="?? ( jemalloc snmalloc )"

RESTRICT="!test? ( test )"

# aws-lc-sys (the crypto provider behind rustls/str0m here) builds the vendored
# AWS-LC through the cmake crate.
BDEPEND="
	dev-build/cmake
"

src_configure() {
	# The workspace has thirteen members and no root package, so a feature of
	# one member has to be named qualified; crabkit-server's cfgs prefer
	# jemalloc over snmalloc over mimalloc, so enabling an alternative on top
	# of the default is enough -- no --no-default-features.
	local myfeatures=(
		$(usex jemalloc "crabkit-server/jemalloc" "")
		$(usex snmalloc "crabkit-server/snmalloc" "")
	)
	cargo_src_configure
}

src_test() {
	# Upstream's [profile.release] is fat LTO with codegen-units=1, and
	# cargo_src_test builds with --release, so the test profile inherits
	# panic = "abort" -- which a test harness cannot be linked against.
	local -x CARGO_PROFILE_RELEASE_PANIC=unwind
	cargo_src_test
}

src_install() {
	# The workspace root is a virtual manifest, so cargo install has to be
	# pointed at the crate holding the crabkit binary.
	cargo_src_install --path crates/server

	dodoc README.md CHANGELOG.md
	# The container seccomp profile adds the io_uring_* calls that Docker's and
	# containerd's default profiles block.
	insinto /usr/share/crabkit
	doins deploy/seccomp-io-uring.json

	if use systemd; then
		# Upstream's unit is written for a hand-installed binary.
		sed -e 's|/usr/local/bin/crabkit|/usr/bin/crabkit|' \
			deploy/crabkit.service > "${T}/crabkit.service" || die
		systemd_newunit "${T}/crabkit.service" crabkit.service
	fi
}
