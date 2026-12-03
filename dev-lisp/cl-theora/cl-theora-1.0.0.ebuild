# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3 toolchain-funcs

DESCRIPTION="A decoder library for the OGG/Theora video format via the theorafile C library"
HOMEPAGE="https://shirakumo.org/docs/cl-theora/"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-theora/2026-11-29/cl-theora-20261129-git.tgz
	-> ${P}.tgz"
S="${WORKDIR}/cl-theora-20261129-git"

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="
	dev-lisp/cffi
	dev-lisp/documentation-utils
	dev-lisp/memory-regions
	dev-lisp/pathname-utils
"

PATCHES=( "${FILESDIR}/${P}-arm64-foreign-library.patch" )

# theorafile is vendored under lib/ (ogg + vorbis + theora amalgamation)
theora_arch() {
	case "${ARCH}" in
		amd64) echo amd64 ;;
		arm64) echo arm64 ;;
		x86) echo i686 ;;
		*) die "unsupported ARCH: ${ARCH}" ;;
	esac
}

src_prepare() {
	default
	# never ship upstream's prebuilt foreign blobs; we build from the bundled source
	rm -f static/*.so static/*.dylib static/*.dll || die
	rmdir static 2>/dev/null || true
	# demos and their build files are not part of the Lisp system
	rm -rf lib/sdl2test lib/csharp lib/visualc || die
}

src_compile() {
	# A CFLAGS/LDFLAGS command-line assignment overrides the Makefile's own
	# `CFLAGS +=` lines, so reproduce what the vendored build needs: -fPIC for
	# the shared object and the asm switches the x86 sources are guarded with.
	local extra="-fPIC"
	case "$(tc-arch)" in
		amd64) extra="${extra} -DOC_X86_ASM -DOC_X86_64_ASM" ;;
		x86) extra="${extra} -DOC_X86_ASM" ;;
	esac
	emake -C lib \
		CC="$(tc-getCC)" \
		AR="$(tc-getAR)" \
		ARCH="$(theora_arch)" \
		CFLAGS="${CFLAGS} ${extra}" \
		LDFLAGS="${LDFLAGS} -lm"
}

src_install() {
	dolib.so "static/libtheorafile-lin-$(theora_arch).so"
	# keep the freshly built object out of the ASDF source tree
	rm -rf static || die
	common-lisp-install-sources .
	common-lisp-install-asdf
	einstalldocs
	dodoc LICENSE
}
