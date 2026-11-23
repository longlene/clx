# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

MY_PN="DeepEP"
MY_P="${MY_PN}-${PV}"

# third-party/fmt submodule pin of the release (used at build time only, but it
# is compiled into the extension).
FMT_COMMIT="a4c7e17133ee9cb6a2f45545f6e974dd3c393efa"

DESCRIPTION="Expert-parallel communication library for MoE inference (SGLang fork)"
HOMEPAGE="
	https://github.com/sgl-project/DeepEP
	https://pypi.org/project/sgl-deep-ep/
"
SRC_URI="
	https://github.com/sgl-project/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/fmtlib/fmt/archive/${FMT_COMMIT}.tar.gz -> fmt-${FMT_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# NVSHMEM and NCCL are linked directly (with an rpath to the NVSHMEM library
# directory), and dev-util/nvidia-cuda-toolkit is needed at runtime as well:
# like sgl-deep-gemm, DeepEP compiles part of its kernels on first use.
RDEPEND="
	>=sci-ml/pytorch-2.7.0[${PYTHON_SINGLE_USEDEP}]
	dev-libs/nccl
	dev-libs/nvshmem
	dev-util/nvidia-cuda-toolkit
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/nvidia-ml-py[${PYTHON_USEDEP}]
	')
"

DEPEND="
	${RDEPEND}
"

# tests/ runs real multi-GPU dispatch, and the deeper test suites are not
# packaged with the release.
RESTRICT="test"

src_unpack() {
	unpack ${A}

	# The GitHub archive leaves third-party/fmt empty.
	rm -rf "${S}/third-party/fmt" || die
	mv "${WORKDIR}/fmt-${FMT_COMMIT}" "${S}/third-party/fmt" || die
}

src_prepare() {
	default

	# Replicate sgl_deep_ep/build_sgl_deep_ep.sh: the sgl-deep-ep distribution is
	# the plain DeepEP tree with the fork's packaging wrapper in front of it, so
	# that the root setup.py (which builds the extension) stays the real build
	# script and only the metadata comes from the packaging layer.
	mv setup.py _deepep_setup.py || die
	cp sgl_deep_ep/setup.py sgl_deep_ep/pyproject.toml sgl_deep_ep/README.md sgl_deep_ep/LICENSE . || die
	cp sgl_deep_ep/prerequisites.py deep_ep/prerequisites.py || die
	cp sgl_deep_ep/__init__.py "${T}/guarded_init.py" || die
	printf '\n\n' >> "${T}/guarded_init.py" || die
	cat deep_ep/__init__.py >> "${T}/guarded_init.py" || die
	mv "${T}/guarded_init.py" deep_ep/__init__.py || die

	# Upstream stamps the CUDA version it built for (its wheels are built per CUDA
	# release); derive it from the toolkit actually present instead.
	local cuda_tag="cu$(sgl_deep_ep_cuda_version | tr -d .)"
	cat > deep_ep/_build_info.py || die <<EOF
EXPECTED_CUDA_MAJOR = $(sgl_deep_ep_cuda_version | cut -d. -f1)
CUDA_TAG = "${cuda_tag}"
EOF
}

# CUDA toolkit version as MAJOR.MINOR, e.g. 13.4.
sgl_deep_ep_cuda_version() {
	"${EPREFIX}/opt/cuda/bin/nvcc" --version | sed -n 's/.*release \([0-9][0-9]*\.[0-9][0-9]*\).*/\1/p' | head -n 1 || die
}

python_compile() {
	# setup.py resolves NVSHMEM/NCCL through find_pkgs (which honours these
	# variables) and hardcodes /usr/local/cuda/include/cccl for the CUDA 13 CCCL
	# headers, so hand it the include path the way upstream's own build script
	# does.
	export CUDA_HOME="${EPREFIX}/opt/cuda"
	export NVSHMEM_DIR="${EPREFIX}/usr"
	export NCCL_DIR="${EPREFIX}/usr"
	export SGL_DEEP_EP_VERSION="${PV}"
	export CPATH="${CUDA_HOME}/include/cccl${CPATH:+:${CPATH}}"
	export CPLUS_INCLUDE_PATH="${CUDA_HOME}/include/cccl${CPLUS_INCLUDE_PATH:+:${CPLUS_INCLUDE_PATH}}"
	export NVCC_PREPEND_FLAGS="-I${CUDA_HOME}/include/cccl${NVCC_PREPEND_FLAGS:+ ${NVCC_PREPEND_FLAGS}}"

	# Upstream builds for Hopper and Blackwell; honour a make.conf override the
	# way sci-ml/pytorch does.
	export TORCH_CUDA_ARCH_LIST="${TORCH_CUDA_ARCH_LIST:-9.0;10.0;10.3}"

	distutils-r1_python_compile
}
