# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="C++ Markdown to HTML header-only parser library"
HOMEPAGE="https://github.com/progsource/maddy"
SRC_URI="https://github.com/progsource/maddy/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Header-only library.

src_install() {
	insinto /usr/include
	doins -r include/maddy
	einstalldocs
}
