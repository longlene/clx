# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Build-once run-anywhere static libc and compiler toolchain"
HOMEPAGE="https://github.com/jart/cosmopolitan"
SRC_URI="https://github.com/jart/cosmopolitan/releases/download/${PV}/cosmocc-${PV}.zip -> ${P}.zip"
S="${WORKDIR}"

LICENSE="ISC GPL-2+ GPL-3+ LGPL-2+ LGPL-2.1+ LGPL-3+ Apache-2.0-with-LLVM-exceptions MIT BSD"
SLOT="0"
# Only x86_64 and aarch64 hosts: everything under bin/ is an APE binary or a
# shell wrapper around one.
KEYWORDS="~amd64 ~arm64"

# APE files are MZ/ELF/Mach-O polyglots and the bundled cross toolchain
# (GCC 14.1.0, Clang 19, newlib/BSD-derived libc parts) is prebuilt; stripping
# or scanning them would corrupt or misreport them.
RESTRICT="strip binchecks"

BDEPEND="
	app-arch/unzip
"

CTOOLDIR="/opt/cosmopolitan/${PV}"

# Upstream has no install rules and its source build bootstraps from a pinned
# prebuilt toolchain (the Makefile downloads cosmocc-3.9.2.zip, 392M, into
# .cosmocc/ and then builds six or more MODEs through APE helpers), so this
# package ships the release toolchain as-is. The tree is relocatable and wired
# together with relative paths -- bin/cosmocc resolves ../libexec/gcc/<triple>/
# 14.1.0/cc1 and ../<triple>/lib/libcosmo.a -- so it has to be installed as one
# unit and it must not go into /usr: unpacked there its 2949 headers (stdio.h,
# fcntl.h, netdb.h, ...) would land in /usr/include and shadow the system libc.

src_install() {
	dodir "${CTOOLDIR}"
	cp -a bin include lib libexec aarch64-linux-cosmo x86_64-linux-cosmo \
		"${ED}${CTOOLDIR}" || die

	# Only the cosmo-prefixed front-ends and the APE linker go into PATH;
	# bin/ also carries its own make, ctags, clang-format, ar.ape, zipobj,
	# mkdeps and friends which must not shadow the system tooling.
	#
	# These have to be wrappers rather than symlinks: cosmocc computes its
	# toolchain root as ${0%/*} and does not resolve $0, so invoking it through
	# a symlink looks for mktemper/compile.ape next to /usr/bin and fails
	# ("line 488: /usr/bin/mktemper: No such file or directory").
	exeinto /usr/bin
	local f
	for f in cosmocc cosmoc++ cosmocross cosmoinstall cosmoar cosmoranlib \
		cosmoaddr2line apelink; do
		printf '#!/bin/sh\nexec "%s/bin/%s" "$@"\n' \
			"${CTOOLDIR}" "${f}" > "${T}/${f}" || die
		doexe "${T}/${f}"
	done

	# Upstream's canonical loader path; without it every APE executable
	# self-extracts a loader into $TMPDIR on first run.
	local ape
	case "${ARCH}" in
		amd64) ape=ape-x86_64.elf ;;
		arm64) ape=ape-aarch64.elf ;;
		*) die "unsupported ARCH: ${ARCH}" ;;
	esac
	dosym "${CTOOLDIR}/bin/${ape}" /usr/bin/ape

	einstalldocs
	dodoc LICENSE.gpl2 LICENSE.gpl3 LICENSE.lgpl2 LICENSE.lgpl3
}
