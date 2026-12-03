# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	ab_glyph@0.2.32
	ab_glyph_rasterizer@0.1.10
	adler2@2.0.1
	aho-corasick@1.1.5
	android_system_properties@0.1.6
	arrayref@0.3.9
	arrayvec@0.7.8
	autocfg@1.5.1
	bitflags@1.3.2
	block-buffer@0.10.4
	bumpalo@3.20.3
	bytemuck@1.25.2
	cc@1.8.0
	cfg-if@1.0.5
	chrono@0.4.45
	core-foundation-sys@0.8.7
	core_detect@1.0.0
	crc32fast@1.5.2
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crypto-common@0.1.7
	deranged@0.5.9
	digest@0.10.7
	either@1.19.0
	encoding_rs@0.8.42
	equivalent@1.0.3
	fdeflate@0.3.7
	find-msvc-tools@0.1.14
	flate2@1.1.10
	futures-core@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	generic-array@0.14.7
	hashbrown@0.17.1
	hayro-ccitt@0.4.0
	hayro-jbig2@0.3.1
	hayro-jpeg2000@0.4.1
	heck@0.5.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	indexmap@2.14.2
	indoc@2.0.7
	itoa@1.0.18
	jpeg-decoder@0.3.2
	js-sys@0.3.106
	libc@0.2.190
	log@0.4.34
	lopdf@0.34.0
	md-5@0.10.6
	memchr@2.8.3
	memoffset@0.9.1
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	multiversion_no_op@1.0.0
	nom@7.1.3
	num-conv@0.2.2
	num-traits@0.2.19
	once_cell@1.21.4
	owned_ttf_parser@0.25.1
	pin-project-lite@0.2.17
	png@0.17.16
	portable-atomic@1.15.0
	powerfmt@0.2.1
	proc-macro2@1.0.107
	pyo3-build-config@0.23.5
	pyo3-ffi@0.23.5
	pyo3-macros-backend@0.23.5
	pyo3-macros@0.23.5
	pyo3@0.23.5
	quote@1.0.47
	rangemap@1.8.0
	rayon-core@1.13.0
	rayon@1.12.0
	regex-automata@0.4.18
	regex-syntax@0.8.11
	regex@1.13.1
	rustversion@1.0.23
	scopeguard@1.2.0
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	shlex@2.0.1
	simd-adler32@0.3.10
	simdutf8@0.1.5
	slab@0.4.12
	strict-num@0.1.1
	syn@2.0.119
	syn@3.0.6
	target-lexicon@0.12.16
	thiserror-impl@2.0.21
	thiserror@2.0.21
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tiny-skia-path@0.11.4
	tiny-skia@0.11.4
	ttf-parser@0.25.1
	typenum@1.20.1
	unicode-ident@1.0.26
	unindent@0.2.4
	version_check@0.9.5
	wasm-bindgen-macro-support@0.2.129
	wasm-bindgen-macro@0.2.129
	wasm-bindgen-shared@0.2.129
	wasm-bindgen@0.2.129
	weezl@0.1.12
	windows-core@0.62.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-result@0.4.1
	windows-strings@0.5.1
	zlib-rs@0.6.8
	zmij@1.0.23
"

inherit common-lisp-3 cargo

MY_P="cl-pdfrune-20261129-git"

DESCRIPTION="Ultra-Fast, Memory-Safe, Permissive PDF Engine in Common Lisp"
HOMEPAGE="https://github.com/gwangjinkim/pdfrune"
# Quicklisp dist 2026-11-29 source snapshot (upstream publishes no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-pdfrune/2026-11-29/cl-pdfrune-20261129-git.tgz
	-> ${P}.tgz
	${CARGO_CRATE_URIS}"
S="${WORKDIR}/${MY_P}"

# bundled Rust crates add these licenses
LICENSE="|| ( MIT Apache-2.0 ) Apache-2.0-with-LLVM-exceptions BSD-2 Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/yason
"

PATCHES=()

src_prepare() {
	default
	# lisp/cl-pdfrune*.asd duplicate the top-level definitions (which point at
	# :pathname "lisp"); keeping both makes ASDF see the system twice
	rm -f lisp/cl-pdfrune.asd lisp/cl-pdfrune-test.asd || die
}

src_configure() {
	cargo_src_configure
}

src_compile() {
	# only the C ABI crate; pdfrune-py is the CPython extension
	cargo_src_compile -p pdfrune-ffi
}

src_install() {
	local so
	so="$(find "${S}" -name libpdfrune_ffi.so -path '*release*' -print -quit)"
	[[ -n ${so} ]] || die "libpdfrune_ffi.so was not built"
	dolib.so "${so}"

	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	dodoc LICENSE-APACHE LICENSE-MIT THIRD_PARTY_NOTICES.md
}
