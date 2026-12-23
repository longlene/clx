# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

KERNEL_VERSION=linux-6.6.59

DESCRIPTION=""
HOMEPAGE=""
SRC_URI="
	https://github.com/containers/libkrunfw/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://cdn.kernel.org/pub/linux/kernel/v6.x/${KERNEL_VERSION}.tar.xz
"

LICENSE=""
SLOT="0"
KEYWORDS="~amd64"

DEPEND="dev-python/pyelftools"
RDEPEND="${DEPEND}"
BDEPEND=""

src_unpack() {
	unpack ${P}.tar.gz
}

src_prepare() {
	default
	sed -e "/KERNEL_TARBALL/{s#=#:=#}" \
		-i Makefile
}

src_compile() {
	make --debug -j1 KERNEL_TARBALL="${DISTDIR}"/${KERNEL_VERSION}.tar.xz
}
