# Copyright 2022 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit common-lisp-3

DESCRIPTION="GTK4/Libadwaita/WebKit bindings for Common Lisp"
HOMEPAGE="https://github.com/bohonghuang/cl-gtk4"
# Quicklisp dist 2026-11-29 source snapshot (upstream ships no release tarball)
SRC_URI="http://beta.quicklisp.org/archive/cl-gtk4/2026-11-29/cl-gtk4-20261129-git.tgz -> ${P}.tgz"
S="${WORKDIR}/cl-gtk4-20261129-git"

LICENSE="LGPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

RDEPEND="${DEPEND}
	dev-libs/gobject-introspection
	gui-libs/gtk:4
	dev-lisp/cl-glib
	dev-lisp/cl-gobject-introspection-wrapper
"

src_prepare() {
	default
	# drop the */example systems (each is the last defsystem in its file)
	sed -i '/defsystem .*\/example/,$d' *.asd || die
	rm -rf examples || die
}
