# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	acpi_tables@0.2.1
	adler2@2.0.1
	aho-corasick@1.1.4
	allocator-api2@0.2.21
	anstream@0.6.21
	anstyle-parse@0.2.7
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.103
	autocfg@1.5.0
	base64@0.22.1
	bincode@2.0.1
	bitfield-macros@0.19.4
	bitfield@0.19.4
	bitflags@1.3.2
	bitflags@2.11.0
	block-buffer@0.10.4
	bumpalo@3.20.2
	bzip2-sys@0.1.13+1.0.8
	bzip2@0.5.2
	caps@0.5.6
	cc@1.2.57
	cfg-if@1.0.4
	cfg_aliases@0.2.1
	chacha20@0.10.2
	colorchoice@1.0.5
	cpufeatures@0.2.17
	cpufeatures@0.3.0
	crc32fast@1.5.0
	crossbeam-channel@0.5.15
	crossbeam-utils@0.8.21
	crypto-common@0.1.7
	digest@0.10.7
	env_filter@1.0.0
	env_logger@0.11.9
	equivalent@1.0.2
	errno@0.3.14
	fastrand@2.5.0
	ffier-bridge@0.4.1
	ffier-builtins@0.4.1
	ffier-gen-rust-client@0.4.1
	ffier-impl@0.4.1
	ffier-rt@0.4.1
	ffier-schema@0.4.1
	ffier@0.4.1
	filetime@0.2.27
	find-msvc-tools@0.1.9
	flate2@1.1.9
	foldhash@0.1.5
	foldhash@0.2.0
	generic-array@0.14.7
	getrandom@0.3.4
	getrandom@0.4.2
	hashbrown@0.15.5
	hashbrown@0.16.1
	heck@0.5.0
	id-arena@2.3.0
	imago@0.2.6
	indexmap@2.13.0
	iocuddle@0.1.1
	is_terminal_polyfill@1.70.2
	itoa@1.0.18
	jiff-static@0.2.23
	jiff@0.2.23
	jobserver@0.1.34
	js-sys@0.3.91
	kbs-types@0.13.0
	kvm-bindings@0.14.1
	kvm-ioctls@0.25.0
	leb128fmt@0.1.0
	libc@0.2.186
	libloading@0.8.9
	libredox@0.1.14
	linux-loader@0.14.0
	linux-raw-sys@0.12.1
	lock_api@0.4.14
	log@0.4.29
	lru@0.16.3
	mach2@0.7.0
	magma-gpu@0.1.90
	maybe-async@0.2.11
	memchr@2.8.0
	memoffset@0.7.1
	memoffset@0.9.1
	miniz_oxide@0.8.9
	nitro-enclaves@0.5.0
	nitro-enclaves@0.6.1
	nix@0.26.4
	nix@0.30.1
	nix@0.31.3
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	page_size@0.6.0
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pin-project-lite@0.2.19
	pin-utils@0.1.0
	pkg-config@0.3.32
	plain@0.2.3
	portable-atomic-util@0.2.6
	portable-atomic@1.13.1
	ppv-lite86@0.2.21
	prettyplease@0.2.37
	proc-macro2@1.0.106
	quote@1.0.45
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.2
	rand@0.9.5
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.9.5
	redox_syscall@0.5.18
	redox_syscall@0.7.3
	regex-automata@0.4.14
	regex-syntax@0.8.10
	regex@1.12.3
	remain@0.2.15
	rustc_version@0.4.1
	rustix@1.1.4
	rustversion@1.0.22
	rutabaga_gfx@0.1.90
	scopeguard@1.2.0
	semver@1.0.27
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.149
	sha2@0.10.9
	shlex@1.3.0
	signal-hook-registry@1.4.8
	signal-hook@0.3.18
	simd-adler32@0.3.8
	sm3@0.4.2
	smallvec@1.16.4
	strum@0.27.2
	strum_macros@0.27.2
	syn@2.0.117
	tar@0.4.45
	tdx@0.1.2
	tempfile@3.27.0
	thiserror-impl@1.0.69
	thiserror-impl@2.0.18
	thiserror@1.0.69
	thiserror@2.0.18
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	typenum@1.19.0
	unicode-ident@1.0.24
	unicode-xid@0.2.6
	unty@0.0.4
	utf8parse@0.2.2
	uuid@1.22.0
	version_check@0.9.5
	vhost@0.17.0
	virtio-bindings@0.2.7
	vm-fdt@0.3.0
	vm-memory@0.18.0
	vmm-sys-util@0.15.0
	vsock@0.5.3
	wasip2@1.0.2+wasi-0.2.9
	wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
	wasm-bindgen-macro-support@0.2.114
	wasm-bindgen-macro@0.2.114
	wasm-bindgen-shared@0.2.114
	wasm-bindgen@0.2.114
	wasm-encoder@0.244.0
	wasm-metadata@0.244.0
	wasmparser@0.244.0
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-link@0.2.1
	windows-sys@0.61.2
	wit-bindgen-core@0.51.0
	wit-bindgen-rust-macro@0.51.0
	wit-bindgen-rust@0.51.0
	wit-bindgen@0.51.0
	wit-component@0.244.0
	wit-parser@0.244.0
	xattr@1.6.1
	zerocopy-derive@0.8.47
	zerocopy@0.8.47
	zmij@1.0.21
	zstd-safe@8.4.0
	zstd-sys@2.2.0+zstd.1.6.0
	zstd@0.14.5
"

inherit cargo

DESCRIPTION="A dynamic library providing Virtualization-based process isolation capabilities"
HOMEPAGE="https://github.com/containers/libkrun"
SRC_URI="
	https://github.com/containers/libkrun/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 ISC MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="
	app-arch/zstd:=
	>=media-libs/virglrenderer-1.3.0
"
# src/libkrun/src/api/payload.rs dlopens libkrunfw.so.6 by name, so this
# release needs the libkrunfw 6.x SONAME (SLOT 0/6).
RDEPEND="${DEPEND}
	dev-libs/libkrunfw:0/6
"

export ZSTD_SYS_USE_PKG_CONFIG=1

src_compile() {
	# the GPU feature split in 2.0.0: GPU=1 selects the display stack,
	# VIRGLRENDERER=1 the virglrenderer backend it used to imply
	emake GPU=1 VIRGLRENDERER=1 BLK=1 NET=1
}

src_install() {
	emake GPU=1 VIRGLRENDERER=1 BLK=1 NET=1 DESTDIR="${D}" PREFIX="/usr" install
}
