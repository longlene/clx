# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	allocator-api2@0.2.22
	approx@0.5.1
	ash@0.38.0+1.3.281
	autocfg@1.5.2
	bitflags@2.13.2
	by_address@1.2.1
	castaway@0.2.4
	cfg-if@1.0.5
	compact_str@0.9.1
	convert_case@0.10.0
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crossterm@0.29.0
	crossterm_winapi@0.9.1
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	deranged@0.5.9
	derive_more-impl@2.1.1
	derive_more@2.1.1
	document-features@0.2.12
	either@1.19.0
	equivalent@1.0.3
	errno@0.3.15
	foldhash@0.2.0
	hashbrown@0.17.2
	heck@0.5.0
	ident_case@1.0.1
	indoc@2.0.9
	instability@0.3.14
	itertools@0.14.0
	itoa@1.0.19
	kasuari@0.4.13
	libc@0.2.191
	libloading@0.8.9
	libm@0.2.16
	line-clipping@0.3.8
	linux-raw-sys@0.12.1
	litrs@1.1.0
	lock_api@0.4.14
	log@0.4.35
	lru@0.18.5
	memmap2@0.9.12
	mio@1.2.6
	num-conv@0.2.2
	num-traits@0.2.19
	num_threads@0.1.8
	palette@0.7.7
	palette_derive@0.7.7
	palette_math@0.7.7
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	portable-atomic@1.15.0
	powerfmt@0.2.1
	proc-macro2@1.0.107
	quote@1.0.47
	ratatui-core@0.1.2
	ratatui-crossterm@0.1.2
	ratatui-widgets@0.3.2
	ratatui@0.30.2
	rayon-core@1.13.0
	rayon@1.12.0
	redox_syscall@0.5.18
	rustc_version@0.4.1
	rustix@1.1.6
	rustversion@1.0.23
	ryu@1.0.23
	scopeguard@1.2.0
	semver@1.0.28
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	signal-hook-mio@0.2.5
	signal-hook-registry@1.4.9
	signal-hook@0.3.18
	smallvec@1.16.6
	static_assertions@1.1.0
	strsim@0.11.1
	strum@0.28.0
	strum_macros@0.28.0
	syn@2.0.119
	syn@3.0.10
	thiserror-impl@2.0.21
	thiserror@2.0.21
	time-core@0.1.9
	time@0.3.55
	unicode-ident@1.0.27
	unicode-segmentation@1.14.0
	unicode-truncate@2.0.1
	unicode-width@0.2.0
	wasi@0.11.1+wasi-snapshot-preview1
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-link@0.2.1
	windows-sys@0.61.2
"

inherit cargo

DESCRIPTION="Pure Rust headless LLM inference engine with CPU and GPU backends"
HOMEPAGE="https://github.com/oktin-labs/oktin"
SRC_URI="
	https://github.com/oktin-labs/oktin/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( Apache-2.0 MIT ) ISC Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"

# GPU backends dlopen their drivers (CUDA/ROCm/Vulkan loader) at runtime, so
# the USE flags only enable the engine code paths, not build-time toolkits
IUSE="cuda rocm vulkan"

src_compile() {
	# daemon only: edge sidecar carries no backend features; workspace root
	# is a virtual manifest anyway
	local myfeatures=()
	use cuda && myfeatures+=( cuda )
	use rocm && myfeatures+=( rocm )
	use vulkan && myfeatures+=( vulkan )
	cargo_src_compile -p oktin-daemon \
		${myfeatures[@]+--features "${myfeatures[*]}"}
	cargo_src_compile -p oktin-edge
}

src_install() {
	# workspace root is a virtual manifest; install each binary crate by path
	cargo_src_install --path crates/oktin-daemon
	cargo_src_install --path sidecars/oktin-edge
	dodoc README.md CHANGELOG.md
}
