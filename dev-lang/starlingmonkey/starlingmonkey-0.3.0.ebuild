# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="The StarlingMonkey JS runtime"
HOMEPAGE="https://github.com/bytecodealliance/StarlingMonkey"
SRC_URI="https://github.com/bytecodealliance/StarlingMonkey/archive/refs/tags/starlingmonkey-v0.3.0.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/StarlingMonkey-starlingmonkey-v${PV}"

LICENSE="TODO"
SLOT="0"
KEYWORDS="~amd64"
