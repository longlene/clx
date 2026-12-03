# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Decorator to automatically detect a mismatch when overriding a method"
HOMEPAGE="https://github.com/mkorpela/overrides"
SRC_URI="https://github.com/mkorpela/overrides/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	default

	# The root conftest only skips the *__py38.py tests on Python below 3.8, which no
	# supported target hits, and its pytest_ignore_collect(path=...) hook argument
	# became collection_path in pytest 8, so pytest refuses to load it as a plugin.
	rm conftest.py || die
}
