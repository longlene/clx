# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake unpacker xdg-utils

QTMIN=6.8
KFMIN=6.0.0
DESCRIPTION="YouTube client for KDE Plasma, playing through mpv"
HOMEPAGE="https://github.com/musabalbahry/glasstube"
SRC_URI="
	https://github.com/musabalbahry/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/musabalbahry/${PN}/releases/download/v${PV}/${PN}_${PV}_amd64.deb -> ${P}-engine.deb
"

S="${WORKDIR}/${P}"

# MIT: the application, and SmartTube's MediaServiceCore the engine is built on
# (NOTICE.md). GPL-2+: NOTICE.md counts a binary linked against a GPL libmpv as
# GPL as a whole. LGPL-3: Qt 6 and KDE Frameworks 6. Apache-2.0/OFL-1.1: the
# caption fonts under data/fonts.
LICENSE="MIT GPL-2+ LGPL-3 Apache-2.0 OFL-1.1"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="
	>=dev-qt/qtbase-${QTMIN}:6[dbus,gui,network,opengl,widgets]
	>=kde-frameworks/kconfig-${KFMIN}:6
	>=kde-frameworks/kwindowsystem-${KFMIN}:6
	>=media-video/mpv-0.29[libmpv]
	media-video/ffmpeg
	net-misc/yt-dlp
	|| ( virtual/jre:28 virtual/jre:27 virtual/jre:25 virtual/jre:21 virtual/jre:17 )
"
DEPEND="${RDEPEND}"

# Upstream installs LICENSE and NOTICE.md to a fixed share/doc/glasstube; point
# that rule at CMAKE_INSTALL_DOCDIR so they land in the versioned doc directory.
PATCHES=( "${FILESDIR}/${P}-docdir.patch" )

src_prepare() {
	cmake_src_prepare

	# The engine (Kotlin, upstream of it a SmartTube checkout) is built by Gradle
	# 8 against the Android SDK's platform 35; neither tool is packaged, so this
	# ebuild ships upstream's build of it from the release archive instead. CMake
	# installs from engine/build/dist, so the directory has to exist for the
	# install rule to be happy; the jars themselves are put in place in
	# src_install.
	mkdir -p engine/build/dist || die
}

src_configure() {
	local mycmakeargs=(
		-DGLASSTUBE_APP_ID=io.github.musabalbahry.GlassTube
		-DGLASSTUBE_TESTS=$(usex test)
		-DCMAKE_INSTALL_DOCDIR="${EPREFIX}/usr/share/doc/${PF}"
	)
	cmake_src_configure
}

src_test() {
	# The tests labelled ui each start a KWin of their own (tests/nested/) and
	# those labelled network talk to YouTube; only the unit label runs headless.
	cmake_src_test -L unit || die
}

src_install() {
	cmake_src_install

	# The engine from upstream's release: plain Java (jars only, no native code),
	# so the same one runs on every architecture even though it travels inside an
	# amd64 archive. run.sh comes from the source tree, which is byte for byte the
	# one upstream installs, and the CMake rule above already gave it its mode.
	local deb_engine="${WORKDIR}/usr/share/${PN}/engine"
	insinto "/usr/share/${PN}/engine"
	doins "${deb_engine}"/*.jar
	doins -r "${deb_engine}/lib"
}

pkg_postinst() {
	xdg_desktop_database_update
	xdg_icon_cache_update
}

pkg_postrm() {
	xdg_desktop_database_update
	xdg_icon_cache_update
}
