# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Translation-based Apple Silicon layer for x86-64 PCs"
HOMEPAGE="https://github.com/tylertms/Stela"
SRC_URI="
	https://github.com/tylertms/Stela/releases/download/v${PV}/stela-v${PV}-linux-x86_64.tar.gz
		-> ${P}-linux-x86_64.tar.gz
"

S="${WORKDIR}/stela-v${PV}-linux-x86_64"

# Upstream's NOTICE states the terms per program: the stela CLI is
# GPL-3.0-or-later, and the stela.efi it carries (containing Linux code) is
# aggregated and distributed as GPL-2.0-only.
LICENSE="GPL-3+ GPL-2"
SLOT="0"
KEYWORDS="-* ~amd64"

# Upstream ships one unstripped binary per platform; this ebuild tracks the
# linux-x86_64 asset, which is also the only one that makes sense: it emulates
# an Apple Silicon Mac on x86-64 hardware.
RESTRICT="strip"
QA_PREBUILT="*"

src_install() {
	dobin stela

	dodoc INSTALL.txt NOTICE
	# einstalldocs does not pick up the top-level LICENSE here
	dodoc LICENSE
	docinto LICENSES
	dodoc LICENSES/*
}
