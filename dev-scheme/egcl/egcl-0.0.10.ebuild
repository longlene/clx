# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	allocator-api2@0.2.21
	autocfg@1.5.1
	bit-set@0.8.0
	bit-vec@0.8.0
	bitflags@2.13.1
	bumpalo@3.20.3
	cc@1.4.7
	cfg-if@1.0.4
	cfg_aliases@0.2.2
	clipboard-win@5.4.1
	crc32fast@1.5.2
	elf@0.8.0
	elf_loader@0.16.0
	endian-type@0.2.0
	equivalent@1.0.2
	errno@0.3.14
	error-code@3.3.2
	fallible-iterator@0.3.0
	fastrand@2.5.0
	find-msvc-tools@0.1.13
	fnv@1.0.7
	foldhash@0.1.5
	getrandom@0.3.4
	getrandom@0.4.3
	gimli@0.32.3
	hashbrown@0.15.5
	hashbrown@0.17.1
	home@0.5.12
	iced-x86@1.21.0
	indexmap@2.14.2
	lazy_static@1.5.0
	libc@0.2.189
	linux-raw-sys@0.12.1
	log@0.4.33
	memchr@2.8.3
	nibble_vec@0.1.0
	nix@0.31.3
	num-traits@0.2.19
	object@0.37.3
	once_cell@1.21.4
	ppv-lite86@0.2.21
	proc-macro2@1.0.107
	proptest@1.11.0
	quick-error@1.2.3
	quote@1.0.47
	r-efi@5.3.0
	r-efi@6.0.0
	radix_trie@0.3.0
	rand@0.9.5
	rand_chacha@0.9.0
	rand_core@0.9.5
	rand_xorshift@0.4.0
	regalloc2@0.15.2
	regex-syntax@0.8.11
	rustc-hash@2.1.3
	rustix@1.1.4
	rusty-fork@0.3.1
	rustyline@18.0.1
	shlex@2.0.1
	smallvec@1.15.2
	socket2@0.6.5
	spin@0.10.1
	stable_deref_trait@1.2.1
	syn@2.0.119
	syscalls@0.8.1
	tempfile@3.27.0
	unarray@0.1.4
	unicode-ident@1.0.24
	unicode-segmentation@1.13.3
	unicode-width@0.2.2
	utf8parse@0.2.2
	wait-timeout@0.2.1
	wasip2@1.0.4+wasi-0.2.12
	windows-link@0.2.1
	windows-sys@0.61.2
	wit-bindgen@0.57.1
	zerocopy-derive@0.8.56
	zerocopy@0.8.56
"

inherit cargo rust-toolchain

# The vendored elf_loader crate (egcl-rt dependency) requires rustc >= 1.93;
# restrict the rust slot picked by rust_pkg_setup to >= 1.93 accordingly.
RUST_MIN_VER="1.93.0"

DESCRIPTION="Experimental Common Lisp implementation in Rust with a tiered JIT"
HOMEPAGE="https://github.com/atgreen/evergreen"
SRC_URI="
	https://github.com/atgreen/evergreen/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/evergreen-${PV}"

LICENSE="GPL-3+ Classpath-exception-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 Boost-1.0 MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="-jvm -python -docs"

# Upstream pins the Rust toolchain to 1.94.1 via rust-toolchain.toml for
# rustup users. The workspace manifest asks for >=1.85, but the vendored
# elf_loader crate needs >=1.93, so that is the real lower bound.
BDEPEND="
	|| ( >=dev-lang/rust-1.93.0 >=dev-lang/rust-bin-1.93.0 )
	sys-apps/coreutils
	sys-devel/binutils
	docs? (
		dev-lang/python
		dev-python/mkdocs
		dev-python/mkdocs-material
	)
	jvm? (
		dev-lang/python
		>=dev-java/openjdk-17
	)
"
RDEPEND="
	dev-vcs/git
	sys-apps/coreutils
	docs? ( dev-lang/python )
	jvm? ( >=dev-java/openjdk-17 )
	python? ( >=dev-lang/python-3.11 )
"

pkg_setup() {
	rust_pkg_setup
}

src_prepare() {
	default

	# Upstream's .cargo/config.toml pins the fully-static x86_64 musl target
	# for their default dev flow; build the dynamic glibc runtime for this
	# architecture instead, as upstream's documented glibc command line does
	# (required for the c-ffi feature and the JVM bridge).
	sed -i -e "s/^target = \"x86_64-unknown-linux-musl\"$/target = \"$(rust_abi)\"/" \
		.cargo/config.toml || die "Failed to retarget .cargo/config.toml to glibc"
}

src_compile() {
	local -a features=( egcl-rt/c-ffi )
	use python && features+=( egcl/python )

	# Only the egcl crate and its path deps; the Android shim and the dev
	# linter are workspace members that are never built here.
	cargo_src_compile -p egcl --features "${features[*]}"

	# Strip before the Lisp image is appended; stripping the final binary
	# would destroy the image trailer (upstream strips for the same reason).
	local bin=${S}/target/$(rust_abi)/release/egcl
	strip --strip-debug "${bin}" || die "Failed to strip ${bin}"

	# Dump the standalone executable: the stripped runtime with the Lisp
	# world (ASDF preloaded) appended via save-lisp-and-die :executable t.
	# The dump runs the baseline/optimizing JIT over the ASDF load and can
	# take a while; upstream caps the equivalent step at 30 minutes.
	cd "${S}" || die
	EGCL_IMAGE_OUT="${WORKDIR}/egcl-image" \
		timeout 1800 "${bin}" --no-init --load scripts/build-image.lisp || die
}

src_install() {
	# Portage must not strip the appended-image binary.
	dostrip -x /usr/bin/egcl

	newbin "${WORKDIR}/egcl-image" egcl
	dobin scripts/install-egcl-forks

	if use jvm; then
		# Native JNI bridge: javac + python3 (class byte-array generation)
		# + a C compiler. Needs a JDK 17+ whose bin/javac and include/
		# resolve through JAVA_HOME (the Makefile derives it from javac).
		make -C lib/egcl-jvm || die "Failed to build the egcl-jvm JNI bridge"

		insinto /usr/lib/egcl
		doins lib/egcl-jvm/build/libegcl_jvm.so

		# ASDF source registry (the default registry searches
		# /usr/share/common-lisp/source/), mirroring upstream's native RPM.
		local dir name
		for dir in egcl-jvm egcl-shake egcl-embed; do
			insinto /usr/share/common-lisp/source/${dir}
			for name in lib/${dir}/*.lisp lib/${dir}/*.asd lib/${dir}/README.md; do
				[[ -e ${name} ]] && doins "${name}"
			done
		done
		# Upstream links the bridge into the egcl-jvm source directory so
		# the ASDF system can dlopen it relative to itself.
		dosym ../../../../lib/egcl/libegcl_jvm.so \
			/usr/share/common-lisp/source/egcl-jvm/libegcl_jvm.so
	fi

	if use docs; then
		# Offline HTML manual, like upstream's RPM (explicit index.html
		# links instead of web-server redirects).
		mkdocs build --strict --site-dir "${WORKDIR}/manual" \
			|| die "Failed to build the HTML manual"
		docinto manual
		# dohtml is banned in EAPI 8; install the site tree with doins.
		doins -r "${WORKDIR}/manual"/*
	fi

	einstalldocs
	dodoc LICENSE LICENSE.classpath-exception
}
