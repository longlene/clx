# Copyright 1999-2017 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit rebar-utils

DESCRIPTION="Socket acceptor pool for TCP protocols"
HOMEPAGE="https://github.com/ninenines/ranch"
SRC_URI="https://github.com/ninenines/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="
	>=dev-lang/erlang-17.1"
DEPEND="${RDEPEND}"

src_prepare() {
	default
	emake clean
}

src_install() {
	# $(get_erl_libs), not /usr/lib/erlang: dev-lang/erlang installs into
	# /usr/$(get_libdir)/erlang, so the hard-coded lib path is off the code path.
	insinto "$(get_erl_libs)/${P}"
	doins -r ebin
	dodoc README.asciidoc LICENSE
}
