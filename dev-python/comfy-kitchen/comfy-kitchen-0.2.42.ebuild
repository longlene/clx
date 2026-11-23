# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# Submodule pins of the v${PV} tag; the GitHub archive leaves both directories
# empty and the CUDA attention kernels are written against these revisions.
CUTLASS_COMMIT="d4b4b494c3c51bf6507e7ab09fbafd1e9fa94f39"
FA_COMMIT="979702c87a8713a8e0a5e9fee122b90d2ef13be5"

DESCRIPTION="Fast kernel library for diffusion inference with multiple backends"
HOMEPAGE="
	https://github.com/Comfy-Org/comfy-kitchen
	https://pypi.org/project/comfy-kitchen/
"
SRC_URI="
	https://github.com/Comfy-Org/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${CUTLASS_COMMIT}.tar.gz -> cutlass-${CUTLASS_COMMIT}.tar.gz
	https://github.com/Dao-AILab/flash-attention/archive/${FA_COMMIT}.tar.gz -> flash-attn-${FA_COMMIT}.tar.gz
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# sci-ml/pytorch is a requirement of the Python side (comfy_kitchen.backends
# imports torch); the optional torch_npu and triton imports are guarded.
RDEPEND="
	>=sci-ml/pytorch-2.1.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/packaging[${PYTHON_USEDEP}]
	')
"

DEPEND="
	${RDEPEND}
	dev-util/nvidia-cuda-toolkit
"

BDEPEND="
	>=dev-build/cmake-3.26
	dev-build/ninja
	$(python_gen_cond_dep '
		dev-python/nanobind[${PYTHON_USEDEP}]
	')
"

# tests/ runs the kernels on a device (and uses pytest-benchmark).
RESTRICT="test"

src_unpack() {
	unpack ${A}

	rm -rf "${S}/third_party/cutlass" "${S}/third_party/flash-attention" || die
	mv "${WORKDIR}/cutlass-${CUTLASS_COMMIT}" "${S}/third_party/cutlass" || die
	mv "${WORKDIR}/flash-attention-${FA_COMMIT}" "${S}/third_party/flash-attention" || die
}

src_prepare() {
	# The HIP backend is opt-in upstream (COMFY_KITCHEN_BUILD_HIP=1) and stays
	# off here; only the CUDA extension is built.
	export CUDA_HOME="${EPREFIX}/opt/cuda"

	# Honour a CUDAARCHS setting from make.conf; the setup.py default
	# (75-real;80-real;89;90a-real;100f;120f) builds six architectures.
	if [[ -n ${CUDAARCHS} ]]; then
		export COMFY_CUDA_ARCHS="${CUDAARCHS// /;}"
	fi

	distutils-r1_src_prepare
}
