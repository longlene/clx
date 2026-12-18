# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..15} )

inherit python-single-r1

COMMIT="c1d103f455beace5b3d79f94581acbd88877f1e7"

DESCRIPTION="A lightweight library for xPU kernel JIT compilation"
HOMEPAGE="https://github.com/deepseek-ai/DeepJIT"
SRC_URI="https://github.com/deepseek-ai/DeepJIT/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/DeepJIT-${COMMIT}"

# Upstream added the LICENSE file in this snapshot (MIT, DeepSeek).
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	dev-libs/elfutils
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/pybind11[${PYTHON_USEDEP}]
	')
"
DEPEND="${RDEPEND}"

src_install() {
	insinto /usr/include
	doins -r include/deep_jit

	dodoc README.md LICENSE
}
