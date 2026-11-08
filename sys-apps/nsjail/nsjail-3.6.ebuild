# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

# Submodule pinned by upstream's ${PV} tag (see the "kafel" gitlink); the
# GitHub source archive leaves the kafel/ directory empty.
KAFEL_COMMIT="76d0f41bf3eb5c4008713d64b9767b461a9129a3"

DESCRIPTION="A light-weight process isolation tool"
HOMEPAGE="https://nsjail.dev/"
SRC_URI="
	https://github.com/google/nsjail/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/google/kafel/archive/${KAFEL_COMMIT}.tar.gz -> kafel-${KAFEL_COMMIT}.tar.gz
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="
	dev-libs/libnl:3
	dev-libs/protobuf:=
"
RDEPEND="
	${DEPEND}
"
BDEPEND="
	sys-devel/bison
	sys-devel/flex
	virtual/pkgconfig
"

DOCS=( config.proto README.md )

src_prepare() {
	default

	rm -rf kafel || die
	ln -s "${WORKDIR}"/kafel-${KAFEL_COMMIT} kafel || die
}

src_compile() {
	# The Makefile hardcodes gcc/g++ unless told otherwise, and it drives the
	# kafel sub-build with the same compiler.
	emake CC="$(tc-getCC)" CXX="$(tc-getCXX)"
}

src_install() {
	dobin nsjail
	doman nsjail.1

	einstalldocs
	# Not part of the default doc set.
	dodoc LICENSE

	docinto configs
	dodoc configs/*
}
