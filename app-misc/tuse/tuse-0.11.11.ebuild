# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aho-corasick@1.1.5
	arboard@3.7.0
	autocfg@1.5.1
	base64@0.22.1
	bitflags@2.13.2
	block-buffer@0.10.4
	bstr@1.14.0
	bytemuck@1.25.2
	byteorder-lite@0.1.0
	cc@1.11.2
	cfg-if@1.0.5
	clipboard-win@5.4.3
	cpufeatures@0.2.17
	crc32fast@1.5.5
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crossterm@0.28.1
	crossterm_winapi@0.9.1
	crunchy@0.2.4
	crypto-common@0.1.7
	deranged@0.5.9
	digest@0.10.7
	dispatch2@0.3.1
	displaydoc@0.2.7
	either@1.19.0
	erased-serde@0.4.11
	errno@0.3.15
	error-code@3.4.0
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	fax@0.2.7
	fdeflate@0.3.7
	filetime@0.2.30
	find-msvc-tools@0.1.15
	flate2@1.1.11
	foldhash@0.1.5
	form_urlencoded@1.2.2
	generic-array@0.14.7
	gethostname@1.1.0
	getrandom@0.2.17
	getrandom@0.3.4
	globset@0.4.21
	half@2.7.1
	hashbrown@0.15.5
	hashlink@0.10.0
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	idna@1.1.0
	idna_adapter@1.2.2
	ignore@0.4.34
	image@0.25.10
	itoa@1.0.19
	libc@0.2.191
	libsqlite3-sys@0.35.0
	linux-raw-sys@0.12.1
	linux-raw-sys@0.4.15
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	lua-src@551.0.2
	luajit-src@210.7.5+63c8f1a
	memchr@2.8.3
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.5
	mlua-sys@0.13.0
	mlua@0.12.2
	moxcms@0.8.1
	num-conv@0.2.2
	num-traits@0.2.19
	objc2-app-kit@0.3.2
	objc2-core-foundation@0.3.2
	objc2-core-graphics@0.3.2
	objc2-encode@4.1.0
	objc2-foundation@0.3.2
	objc2-io-surface@0.3.2
	objc2@0.6.5
	once_cell@1.21.4
	ordered-float@2.10.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	percent-encoding@2.3.2
	pkg-config@0.3.34
	png@0.18.1
	potential_utf@0.1.6
	powerfmt@0.2.1
	proc-macro2@1.0.107
	pulldown-cmark@0.12.2
	pxfm@0.1.30
	quick-error@2.0.1
	quote@1.0.47
	r-efi@5.3.0
	redox_syscall@0.5.18
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	ring@0.17.14
	rusqlite@0.37.0
	rustc-hash@2.1.3
	rustix@0.38.44
	rustix@1.1.6
	rustls-pki-types@1.16.0
	rustls-webpki@0.103.17
	rustls@0.23.46
	same-file@1.0.6
	scopeguard@1.2.0
	serde-value@0.7.0
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	serde_path_to_error@0.1.20
	sha2@0.10.9
	shlex@2.0.1
	signal-hook-mio@0.2.5
	signal-hook-registry@1.4.8
	signal-hook@0.3.18
	simd-adler32@0.3.10
	smallvec@1.16.6
	stable_deref_trait@1.2.1
	subtle@2.6.1
	syn@2.0.119
	syn@3.0.10
	synstructure@0.14.0
	tar@0.4.46
	tiff@0.11.3
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	typeid@1.0.3
	typenum@1.20.1
	unicase@2.10.0
	unicode-ident@1.0.27
	unicode-width@0.2.3
	untrusted@0.9.0
	ureq@2.12.1
	url@2.5.8
	utf8_iter@1.1.0
	utf_types@1.0.0
	vcpkg@0.2.15
	version_check@0.9.5
	walkdir@2.5.0
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	webpki-roots@0.26.11
	webpki-roots@1.0.12
	weezl@0.1.12
	which@8.0.6
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-link@0.2.1
	windows-sys@0.52.0
	windows-sys@0.59.0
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
	wit-bindgen@0.57.1
	writeable@0.6.4
	x11rb-protocol@0.13.2
	x11rb@0.13.2
	yoke-derive@0.8.4
	yoke@0.8.4
	zerocopy-derive@0.8.63
	zerocopy@0.8.63
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.2
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zlib-rs@0.6.8
	zmij@1.0.23
	zune-core@0.5.3
	zune-jpeg@0.5.15
"

RUST_MIN_VER="1.100.0"
PYTHON_COMPAT=( python3_{12..15} )

inherit cargo python-any-r1

DESCRIPTION="Yet another TUI coding agent, but leaner, faster, and more powerful"
HOMEPAGE="https://github.com/ethanhamilthon/tuse"
SRC_URI="
	https://github.com/ethanhamilthon/tuse/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD Boost-1.0 CDLA-Permissive-2.0 ISC Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="app-shells/bash"

BDEPEND="
	test? ( ${PYTHON_DEPS} )
"

DOCS=( README.md release/CHANGELOG.md )

# both rust (via cargo) and python-any-r1 export pkg_setup; the last
# inherit would shadow rust_pkg_setup, so call them by hand
pkg_setup() {
	python-any-r1_pkg_setup
	rust_pkg_setup
}

src_install() {
	# the workspace root Cargo.toml is a virtual manifest; the binary
	# lives in the tuse package under crates/cli
	cargo_src_install --path crates/cli
	einstalldocs
	dodoc LICENSE
	dodoc docs/*.md
	dodoc -r examples
}
