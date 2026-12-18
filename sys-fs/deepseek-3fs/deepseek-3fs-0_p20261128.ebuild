# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	aho-corasick@1.1.3
	android-tzdata@0.1.1
	android_system_properties@0.1.5
	anes@0.1.6
	ansi_term@0.12.1
	anstream@0.6.18
	anstyle@1.0.10
	anstyle-parse@0.2.6
	anstyle-query@1.1.2
	anstyle-wincon@3.0.7
	anyhow@1.0.94
	atomic-wait@1.1.0
	atty@0.2.14
	autocfg@1.4.0
	bindgen@0.69.5
	bindgen@0.71.1
	bitflags@1.3.2
	bitflags@2.6.0
	bumpalo@3.16.0
	byteorder@1.5.0
	bzip2-sys@0.1.11+1.0.8
	cast@0.3.0
	cc@1.2.2
	cexpr@0.6.0
	cfg-if@1.0.0
	cfg_aliases@0.2.1
	chrono@0.4.38
	ciborium@0.2.2
	ciborium-io@0.2.2
	ciborium-ll@0.2.2
	clang-sys@1.8.1
	clap@2.34.0
	clap@4.5.22
	clap_builder@4.5.22
	clap_derive@4.5.18
	clap_lex@0.7.3
	codespan-reporting@0.11.1
	colorchoice@1.0.3
	core-foundation-sys@0.8.7
	crc32c@0.6.8
	criterion@0.5.1
	criterion-plot@0.5.0
	crossbeam-channel@0.5.13
	crossbeam-deque@0.8.5
	crossbeam-epoch@0.9.18
	crossbeam-utils@0.8.20
	crunchy@0.2.2
	cxx@1.0.133
	cxx-build@1.0.133
	cxxbridge-cmd@1.0.133
	cxxbridge-flags@1.0.133
	cxxbridge-macro@1.0.133
	dashmap@6.1.0
	deranged@0.3.11
	derse@0.1.32
	derse-derive@0.1.15
	either@1.13.0
	equivalent@1.0.1
	errno@0.3.10
	fastrand@2.2.0
	foldhash@0.1.3
	getrandom@0.2.15
	getrandom@0.3.1
	glob@0.3.1
	half@2.4.1
	hashbrown@0.14.5
	hashbrown@0.15.2
	heck@0.3.3
	heck@0.5.0
	hermit-abi@0.1.19
	hermit-abi@0.4.0
	iana-time-zone@0.1.61
	iana-time-zone-haiku@0.1.2
	indexmap@2.7.0
	is-terminal@0.4.13
	is_terminal_polyfill@1.70.1
	itertools@0.10.5
	itertools@0.12.1
	itoa@1.0.14
	jobserver@0.1.32
	js-sys@0.3.74
	lazy_static@1.5.0
	lazycell@1.3.0
	libc@0.2.167
	libloading@0.8.6
	librocksdb-sys@0.16.0+8.10.0
	libz-sys@1.1.20
	link-cplusplus@1.0.9
	linux-raw-sys@0.4.14
	lock_api@0.4.12
	lockmap@0.1.6
	log@0.4.22
	lz4-sys@1.11.1+lz4-1.10.0
	memchr@2.7.4
	memoffset@0.6.5
	minimal-lexical@0.2.1
	nix@0.23.2
	nix@0.29.0
	nom@7.1.3
	nu-ansi-term@0.46.0
	num-conv@0.1.0
	num-traits@0.2.19
	once_cell@1.20.2
	oorandom@11.1.4
	overload@0.1.1
	parking_lot_core@0.9.10
	pin-project-lite@0.2.15
	pkg-config@0.3.31
	plotters@0.3.7
	plotters-backend@0.3.7
	plotters-svg@0.3.7
	powerfmt@0.2.0
	ppv-lite86@0.2.20
	prettyplease@0.2.30
	proc-macro-crate@3.2.0
	proc-macro-error@1.0.4
	proc-macro-error-attr@1.0.4
	proc-macro2@1.0.92
	quote@1.0.37
	rand@0.8.5
	rand_chacha@0.3.1
	rand_core@0.6.4
	rayon@1.10.0
	rayon-core@1.12.1
	redox_syscall@0.5.7
	regex@1.11.1
	regex-automata@0.4.9
	regex-syntax@0.8.5
	rocksdb@0.22.0
	rolling-file@0.2.0
	rustc-hash@1.1.0
	rustc-hash@2.1.1
	rustc_version@0.4.1
	rustix@0.38.41
	rustversion@1.0.18
	ryu@1.0.18
	same-file@1.0.6
	scopeguard@0.3.3
	scopeguard@1.2.0
	scratch@1.0.7
	semver@1.0.23
	serde@1.0.215
	serde_derive@1.0.215
	serde_json@1.0.133
	serde_spanned@0.6.8
	sharded-slab@0.1.7
	shared_memory@0.12.4
	shlex@1.3.0
	smallvec@1.13.2
	static_assertions@1.1.0
	strsim@0.11.1
	strsim@0.8.0
	structopt@0.3.26
	structopt-derive@0.4.18
	syn@1.0.109
	syn@2.0.100
	tempfile@3.14.0
	termcolor@1.4.1
	textwrap@0.11.0
	thiserror@1.0.69
	thiserror-impl@1.0.69
	thread_local@1.1.8
	time@0.3.37
	time-core@0.1.2
	time-macros@0.2.19
	tinytemplate@1.2.1
	tinyvec@1.8.0
	tinyvec_macros@0.1.1
	toml@0.8.19
	toml_datetime@0.6.8
	toml_edit@0.22.22
	tracing@0.1.41
	tracing-appender@0.2.3
	tracing-attributes@0.1.28
	tracing-core@0.1.33
	tracing-log@0.2.0
	tracing-serde@0.2.0
	tracing-subscriber@0.3.19
	unicode-ident@1.0.14
	unicode-segmentation@1.12.0
	unicode-width@0.1.14
	utf8parse@0.2.2
	uuid@1.15.1
	valuable@0.1.0
	vcpkg@0.2.15
	vec_map@0.8.2
	version_check@0.9.5
	walkdir@2.5.0
	wasi@0.11.0+wasi-snapshot-preview1
	wasi@0.13.3+wasi-0.2.2
	wasm-bindgen@0.2.97
	wasm-bindgen-backend@0.2.97
	wasm-bindgen-macro@0.2.97
	wasm-bindgen-macro-support@0.2.97
	wasm-bindgen-shared@0.2.97
	web-sys@0.3.74
	win-sys@0.3.1
	winapi@0.3.9
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.9
	winapi-x86_64-pc-windows-gnu@0.4.0
	windows@0.34.0
	windows-core@0.52.0
	windows-sys@0.42.0
	windows-sys@0.52.0
	windows-sys@0.59.0
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.42.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.34.0
	windows_aarch64_msvc@0.42.2
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.34.0
	windows_i686_gnu@0.42.2
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.34.0
	windows_i686_msvc@0.42.2
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.34.0
	windows_x86_64_gnu@0.42.2
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.42.2
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.34.0
	windows_x86_64_msvc@0.42.2
	windows_x86_64_msvc@0.52.6
	winnow@0.6.20
	wit-bindgen-rt@0.33.0
	zerocopy@0.7.35
	zerocopy-derive@0.7.35
	zstd-sys@2.0.13+zstd.1.5.6
"

# cargo first: cmake drives 'cargo build' for chunk_engine/trash_cleaner, the
# cargo eclass provides the offline vendored registry via CARGO_HOME.
# cmake is inherited last so that its src_prepare/compile/install win.
inherit cargo cmake

COMMIT="e23f2af4a0c39a4270888737a35a7327a5e59a5d"
ARROW_COMMIT="b7d2f7ffca66c868bd2fce5b3749c6caa002a7f0"
CLICKHOUSE_CPP_COMMIT="ba9027200d26b812ce513c17a9364b143ece9450"
FMT_COMMIT="8fe893c0ac54c83a08c2492a7ac790c1a2bdd577"
FOLLY_COMMIT="1b7cd10340f565d7fa3fd4f78d6faf14605d77b2"
GOOGLETEST_COMMIT="8d51dc50eb7e7698427fed81b85edad0e032112e"
GTEST_PARALLEL_COMMIT="96f4f904922f9bf66689e749c40f314845baaac8"
JEMALLOC_COMMIT="f96010b7fa8ce5f83802144bdebf2bb7a6679649"
LEVELDB_COMMIT="aa5479bbf47e9df86e0afbb89e6246085f22cdd4"
LIBURING_COMMIT="298c083d75ecde5a8833366167b3b6abff0c8d39"
MIMALLOC_COMMIT="43ce4bd7fd34bcc730c1c7471c99995597415488"
PYBIND11_COMMIT="aa304c9c7d725ffb9d10af08a3b34cb372307020"
ROCKSDB_COMMIT="7c0838e65e7db1dd10b7a8411553c04f2d89fa61"
SCNLIB_COMMIT="eac40e8e7fcaf73f06ea2ffb8a1aaf34f90994f4"
TOML11_COMMIT="86eefc7255f2c70c5b0fc26525d349796032e99e"
ZSTD_COMMIT="63779c798237346c2b245c546c40b72a5a5913fe"

DESCRIPTION="High-performance distributed file system for AI infrastructure"
HOMEPAGE="https://github.com/deepseek-ai/3FS"
SRC_URI="
	${CARGO_CRATE_URIS}
	https://github.com/deepseek-ai/3FS/archive/${COMMIT}.tar.gz
		-> ${P}.gh.tar.gz
	https://github.com/apache/arrow/archive/${ARROW_COMMIT}.tar.gz
		-> deepseek-3fs-arrow-${ARROW_COMMIT}.gh.tar.gz
	https://github.com/ClickHouse/clickhouse-cpp/archive/${CLICKHOUSE_CPP_COMMIT}.tar.gz
		-> deepseek-3fs-clickhouse-cpp-${CLICKHOUSE_CPP_COMMIT}.gh.tar.gz
	https://github.com/fmtlib/fmt/archive/${FMT_COMMIT}.tar.gz
		-> deepseek-3fs-fmt-${FMT_COMMIT}.gh.tar.gz
	https://github.com/facebook/folly/archive/${FOLLY_COMMIT}.tar.gz
		-> deepseek-3fs-folly-${FOLLY_COMMIT}.gh.tar.gz
	https://github.com/google/googletest/archive/${GOOGLETEST_COMMIT}.tar.gz
		-> deepseek-3fs-googletest-${GOOGLETEST_COMMIT}.gh.tar.gz
	https://github.com/google/gtest-parallel/archive/${GTEST_PARALLEL_COMMIT}.tar.gz
		-> deepseek-3fs-gtest-parallel-${GTEST_PARALLEL_COMMIT}.gh.tar.gz
	https://github.com/jemalloc/jemalloc/archive/${JEMALLOC_COMMIT}.tar.gz
		-> deepseek-3fs-jemalloc-${JEMALLOC_COMMIT}.gh.tar.gz
	https://github.com/google/leveldb/archive/${LEVELDB_COMMIT}.tar.gz
		-> deepseek-3fs-leveldb-${LEVELDB_COMMIT}.gh.tar.gz
	https://github.com/axboe/liburing/archive/${LIBURING_COMMIT}.tar.gz
		-> deepseek-3fs-liburing-${LIBURING_COMMIT}.gh.tar.gz
	https://github.com/microsoft/mimalloc/archive/${MIMALLOC_COMMIT}.tar.gz
		-> deepseek-3fs-mimalloc-${MIMALLOC_COMMIT}.gh.tar.gz
	https://github.com/pybind/pybind11/archive/${PYBIND11_COMMIT}.tar.gz
		-> deepseek-3fs-pybind11-${PYBIND11_COMMIT}.gh.tar.gz
	https://github.com/facebook/rocksdb/archive/${ROCKSDB_COMMIT}.tar.gz
		-> deepseek-3fs-rocksdb-${ROCKSDB_COMMIT}.gh.tar.gz
	https://github.com/eliaskosunen/scnlib/archive/${SCNLIB_COMMIT}.tar.gz
		-> deepseek-3fs-scnlib-${SCNLIB_COMMIT}.gh.tar.gz
	https://github.com/ToruNiina/toml11/archive/${TOML11_COMMIT}.tar.gz
		-> deepseek-3fs-toml11-${TOML11_COMMIT}.gh.tar.gz
	https://github.com/facebook/zstd/archive/${ZSTD_COMMIT}.tar.gz
		-> deepseek-3fs-zstd-${ZSTD_COMMIT}.gh.tar.gz
"

S="${WORKDIR}/3FS-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Arrow is built out-of-tree from a pre-fetched snapshot (see the
# apache-arrow-no-git.patch) with ARROW_DEPENDENCY_SOURCE=SYSTEM, so all of
# Arrow's own dependencies have to come from the tree.
DEPEND="
	app-arch/lz4:=
	app-arch/zstd:=
	dev-db/foundationdb
	dev-libs/boost:0=
	dev-libs/libaio
	dev-libs/libuv:=
	dev-libs/re2:=
	dev-libs/thrift
	dev-libs/libutf8proc
	dev-libs/openssl:=
	dev-libs/libbacktrace
	sys-fs/fuse:3
	virtual/zlib
"
RDEPEND="${DEPEND}"
# bindgen (used by librocksdb-sys) needs libclang at build time
BDEPEND="
	>=dev-lang/rust-1.85.0
	>=llvm-core/clang-20:=
	dev-build/autoconf
	dev-build/automake
	virtual/pkgconfig
"

PATCHES=(
	"${FILESDIR}"/apache-arrow-no-git.patch
	"${FILESDIR}"/deepseek-3fs-clang-format-optional.patch
)

src_unpack() {
	# unpacks every non-.crate distfile plus the vendored crate registry
	cargo_src_unpack
	local submodules=(
		"clickhouse-cpp:${CLICKHOUSE_CPP_COMMIT}"
		"fmt:${FMT_COMMIT}"
		"folly:${FOLLY_COMMIT}"
		"googletest:${GOOGLETEST_COMMIT}"
		"gtest-parallel:${GTEST_PARALLEL_COMMIT}"
		"jemalloc:${JEMALLOC_COMMIT}"
		"leveldb:${LEVELDB_COMMIT}"
		"liburing:${LIBURING_COMMIT}"
		"mimalloc:${MIMALLOC_COMMIT}"
		"pybind11:${PYBIND11_COMMIT}"
		"rocksdb:${ROCKSDB_COMMIT}"
		"scnlib:${SCNLIB_COMMIT}"
		"toml11:${TOML11_COMMIT}"
		"zstd:${ZSTD_COMMIT}"
	)
	for entry in "${submodules[@]}"; do
		local name=${entry%%:*}
		local commit=${entry#*:}
		rmdir "${S}/third_party/${name}" || die
		mv "${WORKDIR}/${name}-${commit}" "${S}/third_party/${name}" || die
	done
}

src_prepare() {
	cmake_src_prepare

	# The tree provides shared Boost only (dev-libs/boost without
	# USE=static-libs), and boost_system has been header-only since 1.69, so
	# there is no boost_system-config.cmake for BoostConfig.cmake to load.
	# Both requests are therefore fatal with CMake 4; nothing here uses the
	# Boost::system target, they all link ${Boost_LIBRARIES}.
	sed -i -e 's/^set(Boost_USE_STATIC_LIBS ON)$/set(Boost_USE_STATIC_LIBS OFF)/' \
		-e 's/^find_package(Boost REQUIRED COMPONENTS filesystem system program_options)$/find_package(Boost REQUIRED COMPONENTS filesystem program_options)/' \
		CMakeLists.txt || die
	sed -i -e '/^find_package(Boost 1.51.0 MODULE/,/^)$/ { /^    system$/d }' \
		third_party/folly/CMake/folly-deps.cmake || die
}

src_configure() {
	local mycmakeargs=(
		-DSHUFFLE_METHOD=g++11
		-DARROW_SOURCE_DIR="${WORKDIR}/arrow-${ARROW_COMMIT}"
	)
	cmake_src_configure
}
