# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# No tags/releases upstream; pin the v2.1.0 release commit (2026-10-14).
COMMIT="c1cf914a82e6901c679445f872051ce44ac2cc63"

DESCRIPTION="Tilelang-based kernels"
HOMEPAGE="
	https://pypi.org/project/tile-kernels/
	https://github.com/deepseek-ai/TileKernels
"
SRC_URI="https://github.com/deepseek-ai/TileKernels/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/TileKernels-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"

# No tags upstream; the version file is not committed, pretend the released version.
BDEPEND="
	$(python_gen_cond_dep '
		dev-python/setuptools-scm[${PYTHON_USEDEP}]
	')
	test? (
		$(python_gen_cond_dep '
			dev-python/pytest[${PYTHON_USEDEP}]
			dev-python/pytest-xdist[${PYTHON_USEDEP}]
		')
	)
"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	dev-python/tilelang[${PYTHON_SINGLE_USEDEP}]
"

src_prepare() {
	export SETUPTOOLS_SCM_PRETEND_VERSION="2.1.0"
	distutils-r1_src_prepare
}

distutils_enable_tests pytest
RESTRICT="!test? ( test )"
