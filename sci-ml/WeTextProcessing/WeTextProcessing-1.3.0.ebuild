# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Text Normalization & Inverse Text Normalization"
HOMEPAGE="
	https://github.com/wenet-e2e/WeTextProcessing
	https://pypi.org/project/WeTextProcessing/
"
# Upstream tags are v-prefixed (the 1.0.4 ebuild had the bare form because
# that release predates the v prefix).
SRC_URI="https://github.com/wenet-e2e/WeTextProcessing/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/pynini-2.1.6[${PYTHON_USEDEP}]
	dev-python/importlib-resources[${PYTHON_USEDEP}]
"
BDEPEND="
	>=dev-python/setuptools-scm-6.2[${PYTHON_USEDEP}]
"

distutils_enable_tests pytest

src_prepare() {
	default

	# 1.3.0 dropped setup.py (the old files/version-fix.patch hacked the
	# version out of argv) and derives its version with setuptools_scm, which
	# cannot see a tag in this archive.
	export SETUPTOOLS_SCM_PRETEND_VERSION="${PV}"
}
