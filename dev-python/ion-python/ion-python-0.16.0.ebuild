# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..15} )
inherit distutils-r1

ION_C_COMMIT="493c12251be6ad93b924abb5cf8621e69f1dd2d5"

DESCRIPTION="A Python implementation of Amazon Ion"
HOMEPAGE="https://github.com/amazon-ion/ion-python"
SRC_URI="
	https://github.com/amazon-ion/ion-python/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/amazon-ion/ion-c/archive/${ION_C_COMMIT}.tar.gz -> ion-c-${ION_C_COMMIT}.tar.gz
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	dev-python/jsonconversion[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
BDEPEND="
	${PYTHON_DEPS}
	dev-python/py-build-cmake[${PYTHON_USEDEP}]
"

# The test suite runs against the ion-tests submodule, which ships as the empty
# vectors/ directory in the release archive.
RESTRICT="test"

src_prepare() {
	# src/CMakeLists.txt reaches the C library through add_subdirectory(ion-c/),
	# so the pinned ion-c snapshot has to end up at the submodule's path.
	rmdir "${S}/src/ion-c" || die
	mv "${WORKDIR}/ion-c-${ION_C_COMMIT}" "${S}/src/ion-c" || die

	distutils-r1_src_prepare
}
