# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python wrapper of libjpeg-turbo for decoding and encoding JPEG images"
HOMEPAGE="
	https://github.com/lilohuang/PyTurboJPEG
	https://pypi.org/project/pyturbojpeg/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The distribution is published as pyturbojpeg but installs a single module
# named turbojpeg (setup.py uses py_modules=['turbojpeg']), so consumers write
# "from turbojpeg import TurboJPEG". It is a ctypes wrapper, so it needs the
# libturbojpeg shared library at run time, not only at build time.
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	media-libs/libjpeg-turbo
"

BDEPEND="
	test? (
		>=dev-python/pytest-7[${PYTHON_USEDEP}]
	)
"

# The suite encodes and decodes the sample images shipped in the sdist through
# the system libturbojpeg, so it runs offline.
distutils_enable_tests pytest
