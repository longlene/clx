# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aho-corasick@1.1.5
	allocator-api2@0.2.21
	anyhow@1.0.104
	base64@0.22.1
	bitflags@2.13.2
	block-buffer@0.12.1
	bstr@1.13.1
	bytemuck@1.25.2
	bytemuck_derive@1.12.1
	cc@1.8.0
	cfg-if@1.0.5
	const-oid@0.10.2
	cpufeatures@0.3.1
	crc32fast@1.5.2
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crypto-common@0.2.2
	cty@0.2.2
	digest@0.11.3
	either@1.18.0
	equivalent@1.0.2
	errno@0.3.14
	fastrand@2.5.0
	find-msvc-tools@0.1.14
	foldhash@0.1.5
	foldhash@0.2.0
	getrandom@0.4.3
	gimli@0.34.0
	hashbrown@0.15.5
	hashbrown@0.17.1
	hybrid-array@0.4.15
	indexmap@2.14.2
	itoa@1.0.18
	leb128fmt@0.1.0
	libc@0.2.189
	linux-raw-sys@0.12.1
	memchr@2.8.3
	memmap2@0.9.11
	miniz_oxide@0.9.1
	mold-mimalloc-sys@0.1.49
	once_cell@1.21.4
	proc-macro2@1.0.107
	quote@1.0.47
	r-efi@6.0.0
	rayon-core@1.13.0
	rayon@1.12.0
	rustc-demangle@0.1.28
	rustc-hash@2.1.3
	rustix@1.1.5
	ruzstd@0.8.3
	semver@1.0.28
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	sha1@0.11.0
	sha2@0.11.0
	shlex@2.0.1
	stable_deref_trait@1.2.1
	syn@3.0.9
	tempfile@3.27.0
	twox-hash@2.1.4
	typenum@1.20.1
	unicode-ident@1.0.27
	wasm-encoder@0.258.0
	windows-link@0.2.1
	windows-sys@0.61.2
	zmij@1.0.23
"

inherit cargo toolchain-funcs

DESCRIPTION="Linker for ELF, Mach-O, PE/COFF and WebAssembly"
HOMEPAGE="https://github.com/kevinheavey/bald"
SRC_URI="
	https://github.com/kevinheavey/bald/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+llvm"

# The LTO helper is compiled against the LLVM SDK at build time and records the
# absolute path of that SDK's libLLVM, which the linker dlopen()s whenever a
# link carries LLVM bitcode, so LLVM is a run time dependency too.
RDEPEND="
	llvm? ( llvm-core/llvm:= )
"
DEPEND="${RDEPEND}"

# The suite is thousands of links whose output is compared against GNU ld, LLD
# and cross-architecture toolchains (crates/bald/Cargo.toml declares ~120 [[test]]
# targets); it is not a package test suite in the Portage sense.
RESTRICT="test"

src_configure() {
	# .cargo/config.toml sends x86-64 links through scripts/link-ordered.sh so
	# that upstream's own build gets a profiled function order and falls back to
	# plain cc otherwise; a distro build wants the toolchain compiler here.
	export CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER="$(tc-getCC)"

	if use llvm; then
		# crates/bald-lto-built/build.rs takes LLVM_CONFIG, else llvm-config(1)
		# from PATH. Pin it to the slot Portage picked instead of hoping that the
		# one in PATH matches the dependency.
		local llvm_slot
		llvm_slot=$(best_version llvm-core/llvm | sed -e 's#.*/llvm-##' -e 's#\..*##') || die
		export LLVM_CONFIG="${EPREFIX}/usr/lib/llvm/${llvm_slot}/bin/llvm-config"
		[[ -x ${LLVM_CONFIG} ]] || die "No llvm-config for LLVM ${llvm_slot}"
	fi
}

src_compile() {
	# Only the driver is an installable artifact; the workspace also contains
	# internal tools (bald-bench, bald-lto-build, bald-npm-release, ...).
	local -a cargo_args=( -p bald )
	use llvm || cargo_args+=( --no-default-features )

	cargo_src_compile "${cargo_args[@]}"
}

src_install() {
	# cargo install has no --package, so point it at the member's manifest
	# instead of the workspace root. cargo_src_install only adds --path when
	# the caller did not give one.
	local -a cargo_args=( --path ./crates/bald )
	use llvm || cargo_args+=( --no-default-features )

	cargo_src_install "${cargo_args[@]}"

	dodoc README.md
}
