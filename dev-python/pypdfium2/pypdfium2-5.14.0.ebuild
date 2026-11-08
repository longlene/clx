# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Python bindings to PDFium"
HOMEPAGE="
	https://pypi.org/project/pypdfium2/
	https://github.com/pypdfium2-team/pypdfium2
"
SRC_URI="https://files.pythonhosted.org/packages/4f/a3/c9cc797fc8bdfb8f37b9b0f8b9d02a5fc196b2015f408d53624cab5b0519/pypdfium2-${PV}-py3-none-manylinux_2_17_x86_64.manylinux2014_x86_64.whl"

S="${WORKDIR}"
LICENSE="|| ( BSD Apache-2.0 )"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

#	test? (
#	)

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

python_compile() {
	distutils_wheel_install "${BUILD_DIR}/install" \
		"${DISTDIR}/${A}"
}
