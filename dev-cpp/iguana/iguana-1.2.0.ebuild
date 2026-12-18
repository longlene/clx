# Copyright 2026 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Universal serialization engine for JSON, XML, YAML and protobuf"
HOMEPAGE="https://github.com/qicosmos/iguana"
SRC_URI="https://github.com/qicosmos/iguana/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

# Header-only: no compile or runtime dependencies.
#
# The vendored QuarksLab frozen/ tree has to be installed next to iguana/:
# iguana/field_reflection.hpp includes "frozen/string.h" and the frozen headers
# themselves use <frozen/bits/defines.h>, so frozen/ needs a real
# <prefix>/frozen/ directory -- nesting it under /usr/include/iguana does not
# work. rapidxml/, test/, example/ and benchmark/ are only used by upstream's
# own test/benchmark executables and are not installed.

src_install() {
	insinto /usr/include
	doins -r iguana frozen
	einstalldocs
	dodoc LICENSE
}
