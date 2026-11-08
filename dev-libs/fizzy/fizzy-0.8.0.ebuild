# Copyright 2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Fizzy aims to be a fast, deterministic, and pedantic WebAssembly interpreter"
HOMEPAGE="https://github.com/wasmx/fizzy"
SRC_URI="https://github.com/wasmx/fizzy/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"

PATCHES=(
	"${FILESDIR}/${P}-algorithm-include.patch"
)

SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

RDEPEND="${DEPEND}"
