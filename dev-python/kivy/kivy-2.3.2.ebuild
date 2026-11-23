# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Open source UI framework written in Python"
HOMEPAGE="
	https://kivy.org/
	https://github.com/kivy/kivy
"
SRC_URI="
	https://github.com/kivy/kivy/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/kivy/kivy/commit/dcd8fb2a6ae3f96789d51e00e1ff2f3c2fc339ef.patch
		-> ${PN}-2.3.2-remove-compatibility-code-for-python-2.x.patch
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="wayland X"

DEPEND="
	dev-libs/glib
	media-libs/gstreamer:1.0
	media-libs/libsdl2[wayland?,X?]
	media-libs/sdl2-image
	media-libs/sdl2-mixer
	media-libs/sdl2-ttf
	x11-libs/pango
	virtual/opengl
	>=dev-python/cython-0.29.1[${PYTHON_USEDEP}]
	virtual/pkgconfig
	test? (
		dev-python/pytest-asyncio[${PYTHON_USEDEP}]
		dev-python/pytest-timeout[${PYTHON_USEDEP}]
		dev-python/responses[${PYTHON_USEDEP}]
	)
"
RDEPEND="
	${DEPEND}
	dev-python/filetype[${PYTHON_USEDEP}]
	dev-python/kivy-garden[${PYTHON_USEDEP}]
	dev-python/pygments[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
"

# drop the dead Python 2 branches (upstream commit, not in the 2.3.2 tag);
# Cython >=3.2 refuses to compile them, e.g. assigning dict_keys to a
# 'cdef list' in kivy/graphics/instructions.pyx
PATCHES=(
	"${DISTDIR}/${PN}-2.3.2-remove-compatibility-code-for-python-2.x.patch"
)

EPYTEST_DESELECT+=(
	"kivy/tests/test_uix_textinput.py::TextInputGraphicTest::test_selectall_copy_paste"
)

EPYTEST_IGNORE=(
	"kivy/tests/test_audio.py"
	"kivy/tests/test_benchmark.py"
	"kivy/tests/test_clipboard.py"
	"kivy/tests/test_video.py"
)

EPYTEST_PLUGINS=( pytest-asyncio )

distutils_enable_tests pytest

python_install_all() {
	distutils-r1_python_install_all
	dodoc LICENSE
}

src_configure() {
	# kivy honours these variables; set both explicitly so that stale
	# values in the environment cannot enable a provider on its own
	export USE_WAYLAND=$(usex wayland 1 0)
	export USE_X11=$(usex X 1 0)
	distutils-r1_src_configure
}

python_test() {
	export nonetwork=1
	export NONETWORK=1
	# the tests import kivy from the install tree
	cd "${BUILD_DIR}/install$(python_get_sitedir)" || die
	epytest -o addopts=
	rm results.png || die
}
