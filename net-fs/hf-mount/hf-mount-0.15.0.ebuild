# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aho-corasick@1.1.5
	ambient-authority@0.0.2
	android_system_properties@0.1.6
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.105
	approx@0.5.1
	arrayvec@0.7.9
	async-compression@0.4.54
	async-trait@0.1.92
	atomic-waker@1.1.2
	autocfg@1.5.1
	aws-lc-rs@1.19.0
	aws-lc-sys@0.47.0
	base64@0.22.1
	base64@0.23.1
	bitflags@2.13.2
	blake3@1.8.9
	block-buffer@0.12.1
	block2@0.6.2
	bstr@1.14.0
	bumpalo@3.20.4
	bytemuck@1.25.2
	byteorder@1.5.1
	bytes@1.12.2
	cap-primitives@4.0.3
	cap-std@4.0.3
	cc@1.12.0
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	chrono@0.4.45
	clap@4.6.10
	clap_builder@4.6.10
	clap_derive@4.6.9
	clap_lex@1.1.2
	cmake@0.1.58
	colorchoice@1.0.5
	colored@3.1.1
	combine@4.6.9
	compression-codecs@0.4.49
	compression-core@0.4.34
	const-oid@0.10.3
	const-str@1.1.0
	const_panic@0.2.17
	constant_time_eq@0.6.2
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-foundation@0.9.4
	core_detect@1.0.0
	countio@0.3.0
	cpufeatures@0.3.1
	crc-fast@1.10.0
	crc32fast@1.5.6
	crossbeam-channel@0.5.17
	crossbeam-utils@0.8.23
	crypto-common@0.1.7
	crypto-common@0.2.2
	ctrlc@3.5.3
	deranged@0.5.9
	digest@0.10.7
	digest@0.11.3
	dirs-sys@0.5.0
	dirs@6.0.0
	dispatch2@0.3.1
	displaydoc@0.2.7
	dunce@1.0.5
	either@1.19.0
	encoding_rs@0.8.44
	equivalent@1.0.3
	errno@0.3.15
	fastrand@2.5.0
	filetime@0.2.30
	find-msvc-tools@0.1.16
	flate2@1.1.11
	fnv@1.0.7
	foreign-types-shared@0.1.1
	foreign-types@0.3.2
	form_urlencoded@1.2.3
	fs-set-times@0.20.4
	fs_extra@1.3.0
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	gearhash@0.1.4
	generic-array@0.14.7
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.3
	h2@0.4.21
	hashbrown@0.17.2
	heapify@0.2.0
	heck@0.5.0
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.6.0
	httparse@1.10.1
	httpdate@1.0.3
	humantime@2.4.0
	hybrid-array@0.4.15
	hyper-rustls@0.27.10
	hyper-tls@0.6.0
	hyper-util@0.1.21
	hyper@1.13.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	idna@1.1.0
	idna_adapter@1.2.2
	indexmap@2.14.2
	io-extras@0.19.1
	io-lifetimes@2.0.4
	io-lifetimes@3.0.2
	ipnet@2.12.3
	is_terminal_polyfill@1.70.2
	itertools@0.14.0
	itoa@1.0.19
	jni-macros@0.22.4
	jni-sys-macros@0.4.1
	jni-sys@0.4.1
	jni@0.22.4
	jobserver@0.1.35
	js-sys@0.3.107
	konst@0.4.3
	konst_proc_macros@0.4.1
	lazy_static@1.5.1
	libc@0.2.191
	libredox@0.1.25
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	lru-slab@0.1.3
	lz4_flex@0.13.2
	matchers@0.2.0
	maybe-owned@0.3.4
	memchr@2.8.3
	memoffset@0.9.1
	mime@0.3.18
	miniz_oxide@0.9.1
	mio@1.2.5
	more-asserts@0.3.1
	multiversion_no_op@1.0.0
	native-tls@0.2.18
	nix@0.30.1
	nix@0.32.0
	ntapi@0.4.3
	nu-ansi-term@0.50.3
	num-conv@0.2.2
	num-derive@0.4.2
	num-traits@0.2.19
	num_enum@0.7.6
	num_enum_derive@0.7.6
	objc2-core-foundation@0.3.2
	objc2-encode@4.1.0
	objc2-foundation@0.3.2
	objc2-io-kit@0.3.2
	objc2-open-directory@0.3.2
	objc2-system-configuration@0.3.2
	objc2@0.6.5
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	oneshot@0.1.13
	openssl-macros@0.1.1
	openssl-probe@0.2.2
	openssl-src@300.6.1+3.6.3
	openssl-sys@0.9.118
	openssl@0.10.82
	option-ext@0.2.0
	os_str_bytes@6.6.1
	page_size@0.6.0
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	percent-encoding@2.3.2
	pin-project-internal@1.2.0
	pin-project-lite@0.2.18
	pin-project@1.2.0
	pkg-config@0.3.34
	potential_utf@0.1.6
	powerfmt@0.2.1
	ppv-lite86@0.2.21
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.47
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.4
	rand@0.9.5
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.9.5
	rand_pcg@0.10.3
	redb@3.1.3
	redox_syscall@0.5.18
	redox_users@0.5.3
	ref-cast-impl@1.0.27
	ref-cast@1.0.27
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	reqwest-middleware@0.5.2
	reqwest@0.12.28
	reqwest@0.13.5
	ring@0.17.14
	rustc-hash@2.1.3
	rustc_version@0.4.1
	rustix-linux-procfs@0.1.1
	rustix@1.1.6
	rustls-native-certs@0.8.5
	rustls-pki-types@1.16.0
	rustls-platform-verifier-android@0.2.0
	rustls-platform-verifier@0.7.1
	rustls-webpki@0.103.17
	rustls@0.23.46
	rustversion@1.0.23
	ryu@1.0.23
	safe-transmute@0.11.3
	same-file@1.0.6
	schannel@0.1.30
	scopeguard@1.2.0
	security-framework-sys@2.17.0
	security-framework@3.7.0
	semver@1.0.28
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	serde_repr@0.1.21
	serde_urlencoded@0.7.1
	serde_with@3.25.0
	sha2@0.11.3
	sharded-slab@0.1.7
	shellexpand@3.1.2
	shlex@2.0.1
	signal-hook-registry@1.4.8
	simd-adler32@0.3.10
	simd_cesu8@1.2.0
	simdutf8@0.1.5
	slab@0.4.12
	smallvec@1.16.6
	socket2@0.6.5
	spin@0.10.1
	stable_deref_trait@1.2.1
	static_assertions@1.1.0
	statrs@0.18.0
	strsim@0.11.1
	subtle@2.6.1
	symlink@0.1.0
	syn@2.0.119
	syn@3.0.10
	sync_wrapper@1.0.2
	synstructure@0.14.0
	sysinfo@0.39.6
	system-configuration-sys@0.6.0
	system-configuration@0.7.0
	tempfile@3.27.0
	thiserror-impl@2.0.21
	thiserror@2.0.21
	thread_local@1.1.10
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	tinyvec@1.13.3
	tokio-macros@2.7.2
	tokio-native-tls@0.3.1
	tokio-retry@0.3.2
	tokio-rustls@0.26.6
	tokio-util@0.7.20
	tokio@1.54.1
	tokio_with_wasm@0.8.8
	tokio_with_wasm_proc@0.8.8
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.21+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-appender@0.2.5
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-log@0.2.0
	tracing-serde@0.2.0
	tracing-subscriber@0.3.23
	tracing@0.1.44
	try-lock@0.2.5
	twox-hash@2.1.5
	typenum@1.20.1
	typewit@1.15.2
	ulid@1.2.1
	unicode-ident@1.0.27
	untrusted@0.9.0
	url@2.5.9
	urlencoding@2.1.3
	utf8_iter@1.1.0
	utf8parse@0.2.2
	utf_types@1.0.0
	uuid@1.29.3
	valuable@0.1.1
	vcpkg@0.2.15
	version_check@0.9.5
	walkdir@2.5.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasi@0.14.7+wasi-0.2.4
	wasip2@1.0.4+wasi-0.2.12
	wasite@1.0.2
	wasm-bindgen-futures@0.4.80
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	wasm-streams@0.4.2
	wasm-streams@0.5.0
	web-sys@0.3.107
	web-time@1.1.0
	webpki-root-certs@1.0.12
	whoami@2.1.3
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-collections@0.3.2
	windows-core@0.62.2
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.101.0
	windows-link@0.2.1
	windows-numerics@0.3.1
	windows-registry@0.6.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.101.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows-threading@0.2.1
	windows@0.62.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@1.0.5
	winx@0.36.5
	wit-bindgen@0.57.1
	writeable@0.6.4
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

declare -A GIT_CRATES=(
	[fuser]='https://github.com/huggingface/fuser;e3e200be269b219a07537fbf9e30ddb842cb21aa;fuser-%commit%'
	[nfsserve]='https://github.com/huggingface/nfsserve;022b8523fda8e69f6e431898e51157c3c97fa409;nfsserve-%commit%'
	[xet-client]='https://github.com/huggingface/xet-core;23e3af861d17e705003467b8ac8ce50ea5c819c4;xet-core-%commit%/xet_client'
	[xet-core-structures]='https://github.com/huggingface/xet-core;23e3af861d17e705003467b8ac8ce50ea5c819c4;xet-core-%commit%/xet_core_structures'
	[xet-data]='https://github.com/huggingface/xet-core;23e3af861d17e705003467b8ac8ce50ea5c819c4;xet-core-%commit%/xet_data'
	[xet-runtime]='https://github.com/huggingface/xet-core;23e3af861d17e705003467b8ac8ce50ea5c819c4;xet-core-%commit%/xet_runtime'
)

RUST_MIN_VER="1.89.0"

inherit cargo

DESCRIPTION="Mount Hugging Face Buckets and repos as a local filesystem using FUSE or NFS"
HOMEPAGE="https://github.com/huggingface/hf-mount"
SRC_URI="
	https://github.com/huggingface/hf-mount/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="Apache-2.0"
# Dependent crate licenses
LICENSE+="
	Apache-2.0-with-LLVM-exceptions BSD CDLA-Permissive-2.0 ISC MIT
	MPL-2.0 Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream pins fuser and nfsserve to Hugging Face forks in its own
# [patch.crates-io] table and takes the four xet-core crates straight from
# git. Cargo only honours [patch] tables found in the workspace, not in
# $CARGO_HOME/config.toml, and the GIT_CRATES URLs cannot carry the ".git"
# suffix both the manifest and the lockfile use (GitHub has no .git/archive
# download URL), so the local overrides are written into the workspace here.
src_prepare() {
	default

	local crate uri commit dir
	local -A crates_io=() git_urls=()
	for crate in "${!GIT_CRATES[@]}"; do
		IFS=';' read -r uri commit dir <<< "${GIT_CRATES[${crate}]}"
		: "${dir:=${crate}-%commit%}"
		dir=${dir//%commit%/${commit}}
		case "${crate}" in
			fuser|nfsserve)
				crates_io["${crate}"]="{ path = \"${WORKDIR}/${dir}\" }"
			;;
			*)
				git_urls["${uri}.git"]+=" ${crate} = { path = \"${WORKDIR}/${dir}\" };;"
			;;
		esac
	done

	mkdir -p "${S}/.cargo" || die
	{
		[[ -n ${crates_io[*]} ]] || die "no crates-io patches computed"
		printf '[patch.crates-io]\n'
		for crate in "${!crates_io[@]}"; do
			printf '%s = %s\n' "${crate}" "${crates_io[${crate}]}"
		done
		for uri in "${!git_urls[@]}"; do
			printf '\n[patch.%s]\n' "'${uri}'"
			printf '%s\n' "${git_urls[${uri}]//;;/$'\n'}"
		done
	} > "${S}/.cargo/config.toml" || die

	# the eclass passes --frozen, so let cargo rewrite the lockfile to the
	# patched (local path) sources while we still can
	cargo metadata --offline --format-version 1 > /dev/null || die \
		"failed to re-resolve dependencies against the vendored git forks"
}

src_install() {
	cargo_src_install
	einstalldocs
}
