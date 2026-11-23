# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop qmake-utils xdg

DESCRIPTION="Fast, keyboard-first SQLite database browser and SQL editor"
HOMEPAGE="https://github.com/FabianJ-L/omasql"
SRC_URI="https://github.com/FabianJ-L/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"

RESTRICT="!test? ( test )"

# The QML/QuickControls2 UI comes from qtdeclarative; qtwayland is needed for the
# Wayland platform plugin (the app also runs under X11). The file picker goes
# through org.freedesktop.portal.FileChooser, so xdg-desktop-portal at runtime.
# Note the app links -lsqlite3 directly rather than using QT += sql.
RDEPEND="
	dev-db/sqlite:3
	dev-qt/qtbase[concurrent,dbus,gui]
	dev-qt/qtdeclarative
	dev-qt/qtwayland
	sys-apps/xdg-desktop-portal
"

DEPEND="
	${RDEPEND}
"

src_configure() {
	eqmake6 omasql.pro
}

src_compile() {
	emake
}

src_test() {
	cd "${S}/tests" || die
	eqmake6 omasql_tests.pro
	emake

	# Headless: the tests instantiate QML-backed classes.
	QT_QPA_PLATFORM=offscreen ./omasql_tests || die
}

src_install() {
	dobin omasql

	# Scalable, so it belongs in the icon theme rather than /usr/share/pixmaps.
	newicon -s scalable pkgbuild/omasql.svg ${PN}.svg
	domenu "${S}/pkgbuild/omasql.desktop"

	einstalldocs
}
