# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

COMMIT="0469802eb9b55868b8cc89e992eadf5f6f046925"
COMMIT_CONSLIB="a8d9a70974b1ad1f945aa955edca1e180c7bdf61"
COMMIT_CONS_RE="fee3ad84098bfa7970b7f86e9f2733c645a19dd3"
COMMIT_CHAR_CLASSES="8e0149ed2748ca8060e447d274809a50c2ee325f"

DESCRIPTION="GNU sed clone in Common Lisp, with SIMD fast paths"
HOMEPAGE="https://github.com/amno1/cons-sed"
SRC_URI="
	https://github.com/amno1/cons-sed/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/amno1/conslib/archive/${COMMIT_CONSLIB}.tar.gz -> ${PN}-conslib.tar.gz
	https://github.com/amno1/cons-re/archive/${COMMIT_CONS_RE}.tar.gz -> ${PN}-cons-re.tar.gz
	https://github.com/amno1/character-classes/archive/${COMMIT_CHAR_CLASSES}.tar.gz -> ${PN}-character-classes.tar.gz
"
S="${WORKDIR}/cons-sed-${COMMIT}"

LICENSE="GPL-3"
SLOT="0"
# requires x86-64 (sb-simd); SIMD paths dispatch at runtime via CPUID
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="strip !test? ( test )"

# The ASDF systems of the vendored deps resolve from sibling directories
# of S; SBCL's bundled sb-posix/sb-simd contribs cover the rest, and the
# standalone image additionally needs the runtime's libzstd.
BDEPEND=">=dev-lisp/sbcl-2.6.7"
RDEPEND="
	>=dev-lisp/sbcl-2.6.7
	app-arch/zstd
	dev-lisp/character-classes
	dev-lisp/conslib
	dev-lisp/cons-re
"

src_unpack() {
	unpack "${P}".gh.tar.gz
	local dep
	for dep in conslib cons-re character-classes; do
		unpack "${PN}-${dep}.tar.gz"
		mv "${WORKDIR}/${dep}-"* "${WORKDIR}/${dep}" || die
	done
}

src_compile() {
	emake LISP=sbcl bin/lsed
}

src_test() {
	# GNU sed baseline for the parity harnesses; some tests hardcode the
	# canonical /usr/bin/sed path, which is not where it lives everywhere.
	local gnu_sed
	gnu_sed=$(command -v gsed || command -v sed) || die "no GNU sed found for tests"
	grep -rl '/usr/bin/sed' tests/ | xargs sed -i "s|/usr/bin/sed|${gnu_sed}|g" || die
	emake LISP=sbcl test GNU_SED="${gnu_sed}"
}

src_install() {
	dobin bin/lsed
	common-lisp-install-sources -t all src
	common-lisp-install-asdf
	dodoc readme.md
}
