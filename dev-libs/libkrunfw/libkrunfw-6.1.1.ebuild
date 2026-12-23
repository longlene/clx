# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# libkrunfw >= 6.x builds the libkrun/linux fork kernel (patches are part
# of the branch); the branch tag matching ${PV} is used for a stable distfile.
KERNEL_VERSION="7.3.8"
KERNEL_KRUN_TAG="v6.1.1-7.3.8"

DESCRIPTION="A library bundling a Linux kernel in a dynamic library"
HOMEPAGE="https://github.com/containers/libkrunfw/"
SRC_URI="
	https://github.com/containers/libkrunfw/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/libkrun/linux/archive/refs/tags/${KERNEL_KRUN_TAG}.tar.gz -> ${PN}-kernel-${KERNEL_VERSION}.tar.gz
"

LICENSE="LGPL-2.1"
# incompatible ABI with the 5.x series, same slot, new subslot (libkrunfw.so.6)
SLOT="0/6"
KEYWORDS="~amd64 ~arm64"

RDEPEND="${DEPEND}"
BDEPEND="
	dev-python/pyelftools
"

src_unpack() {
	unpack ${P}.tar.gz
}

src_compile() {
	local arch
	if use amd64 ; then
		arch=x86_64
	elif use arm64 ; then
		arch=arm64
	fi

	# KERNEL_TARBALL points at the fetched fork kernel so the Makefile
	# never curls it; KERNEL_SOURCES must match the GitHub archive's
	# root directory name; STRIP=: keeps the Makefile from stripping
	# libkrunfw.so (it embeds the kernel payload as data).
	emake ARCH="${arch}" \
		KERNEL_TARBALL="${DISTDIR}/${PN}-kernel-${KERNEL_VERSION}.tar.gz" \
		KERNEL_SOURCES="linux-${KERNEL_KRUN_TAG#v}" \
		STRIP=:
}

src_install() {
	emake DESTDIR="${D}" PREFIX="/usr" install
}
