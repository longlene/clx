# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="slint GUI toolkit"
HOMEPAGE="https://slint.dev/"
SRC_URI="https://github.com/slint-ui/slint/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

# Triple-licensed upstream (GPL-3.0-only OR Slint Royalty-free 2.0 OR
# Slint Software 3.0); distributed here under the GPL-3 branch.
LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="
	>=dev-build/corrosion-0.6
	dev-build/cmake
	dev-lang/rust
"
RDEPEND="${DEPEND}"
