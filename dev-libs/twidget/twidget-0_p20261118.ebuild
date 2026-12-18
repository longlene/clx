# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

COMMIT="78145f8ca7f929188c3d704f4097b9bdc5907d6d"
# widget-sandbox is twidget's other half: the build takes its shared gesture policy
# (compiled into twidget_core), its twidget/*.h headers and packages/core/profile.json,
# which CMake turns into tw_ua_stylesheet.h. README pins v0.6.0; newer releases only add
# validator caps, so the newest is used. Unpacks to ${WORKDIR}/widget-sandbox-${WS_PV}.
WS_PV="0.6.5"

DESCRIPTION="Native renderers for Telegram's HTML widgets on a litehtml fork"
HOMEPAGE="https://github.com/TelegramMessenger/twidget"
SRC_URI="
	https://github.com/TelegramMessenger/twidget/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/TelegramMessenger/widget-sandbox/archive/refs/tags/v${WS_PV}.tar.gz
		-> widget-sandbox-${WS_PV}.gh.tar.gz
"
S="${WORKDIR}/twidget-${COMMIT}"

# BSD is Gentoo's name for the 3-clause license both twidget and its litehtml fork use;
# the vendored Gumbo parser is Apache-2.0.
LICENSE="BSD Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

# Qt is not a USE flag here: the QPainter backend is the only backend this platform
# has, and without it the build would install just the archives of litehtml and its
# renderer core, which nothing outside the source tree can paint with.
DEPEND="dev-qt/qtbase:6[gui]"

PATCHES=( "${FILESDIR}/${P}-install-rules.patch" )

src_configure() {
	local mycmakeargs=(
		-DTWIDGET_QT=ON
		-DTWIDGET_WIDGET_SANDBOX="${WORKDIR}/widget-sandbox-${WS_PV}"
		-DTWIDGET_BUILD_TESTS=$(usex test)
	)
	cmake_src_configure
}

src_test() {
	cmake_src_test
}

src_install() {
	cmake_src_install
	einstalldocs
	dodoc LICENSE THIRD_PARTY_NOTICES.md docs/TWIDGET_CORE.md
}
