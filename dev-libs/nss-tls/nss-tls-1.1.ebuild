# Copyright 2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

DESCRIPTION="A DNS over HTTPS resolver for glibc"
HOMEPAGE="https://github.com/dimkr/nss-tls"
# 1.0 was tagged v1.0, the 1.1 tag has no v prefix
SRC_URI="https://github.com/dimkr/nss-tls/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="LGPL-2.1"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

# meson.build asks for libsoup-2.4, which is not the pkg-config name exposed by
# the SLOT=3 libsoup
DEPEND="
	dev-libs/glib
	net-libs/libsoup:2.4=
"
RDEPEND="${DEPEND}"
