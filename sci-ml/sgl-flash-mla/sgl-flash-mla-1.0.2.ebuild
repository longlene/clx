# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_PN="FlashMLA"
MY_P="${MY_PN}-${PV}"

# csrc/3rdparty/cutlass submodule pin of this tag (the same revision
# sci-ml/sgl-deep-gemm vendors); vendored because these kernels are written
# against that exact CUTLASS.
CUTLASS_COMMIT="2c85f497547eb441f0fe80bfb0fb2e6f9add1719"

DESCRIPTION="FlashMLA: efficient multi-head latent attention kernels for SGLang"
HOMEPAGE="
	https://github.com/sgl-project/FlashMLA
	https://pypi.org/project/sgl-flash-mla/
"
SRC_URI="
	https://github.com/sgl-project/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${CUTLASS_COMMIT}.tar.gz -> cutlass-${CUTLASS_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0 BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The release tag and flash_mla/VERSION (the wheel version, 1.0.0 here) move
# independently; ${PV} follows the tag.
RDEPEND="
	>=sci-ml/pytorch-2.7.0[${PYTHON_SINGLE_USEDEP}]
"

DEPEND="
	${RDEPEND}
	dev-util/nvidia-cuda-toolkit
"

# tests/ needs a Blackwell GPU: the kernels are instantiated for sm_100a and
# sm_103a only.
RESTRICT="test"

src_unpack() {
	unpack ${A}

	# The GitHub archive leaves the cutlass submodule directory empty.
	rm -rf "${S}/csrc/3rdparty/cutlass" || die
	mv "${WORKDIR}/cutlass-${CUTLASS_COMMIT}" "${S}/csrc/3rdparty/cutlass" || die
}

python_compile() {
	export CUDA_HOME="${EPREFIX}/opt/cuda"
	# The kernels are sm_100a/sm_103a; keep upstream's list rather than
	# TORCH_CUDA_ARCH_LIST, which would drop the architecture-specific suffixes.
	distutils-r1_python_compile
}
