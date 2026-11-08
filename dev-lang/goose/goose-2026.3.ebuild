# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Memory-safe systems language with no heap allocator, GC, or lifetimes"
HOMEPAGE="https://github.com/aardappel/goose"
SRC_URI="https://github.com/aardappel/goose/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# Apache-2.0 upstream; vendored TinyCC (third_party/tinycc) is LGPL-2.1,
# vendored cute_spirv (third_party/cute_spirv) is MIT, subprocess is public domain.
LICENSE="Apache-2.0 LGPL-2.1 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream vendors TinyCC (third_party/tinycc) and builds it in-process as the
# C backend (cmake/libtcc.cmake); no system package provides this variant, so
# the bundled copy stays. goose invokes the system C toolchain at run time to
# compile and link programs ("goose build"), hence binutils.
RDEPEND="sys-devel/binutils"

# Upstream has no install() rules (cmake --install is a no-op); its own release
# packager (scripts/package_release.py) ships goose, tcclib/ and stdlib/ side by
# side. StdlibDirs (src/main.cpp) and the TCC lib path are executable-relative,
# so replicate that layout: /usr/bin/goose + /usr/lib/goose/{stdlib,tcclib}.
src_install() {
	dobin "${BUILD_DIR}/goose"

	insinto "/usr/lib/${PN}"
	doins -r "${BUILD_DIR}/tcclib"
	doins -r stdlib

	dodoc README.md
	docinto samples
	dodoc samples/*.goose samples/README.md
	docinto docs
	dodoc docs/*.md
}

pkg_postinst() {
	elog "The compiler finds its standard library at /usr/lib/${PN}/stdlib and"
	elog "the TinyCC support files at /usr/lib/${PN}/tcclib (executable-relative)."
	elog "Set GOOSE_STDLIB to override the stdlib location."
}
