# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# The repository has no tags, so the snapshot is pinned to a commit; upstream
# declares version 1.0.0 in pyproject.toml.
COMMIT="28091c1532e869bc7aee91fc0aef6b3e6fd0b2e0"

DESCRIPTION="Inference code for a vision-language foundation model for driving"
HOMEPAGE="https://github.com/QwenLM/Qwen-Drive-1.0"
SRC_URI="https://github.com/QwenLM/Qwen-Drive-1.0/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/Qwen-Drive-1.0-${COMMIT}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream pins transformers>=5.14.0,<5.15.0; no 5.14.x exists in any repo, so
# the ceiling is dropped and the module is used with the 5.22 line (imports,
# config class and the AutoConfig/AutoModel registration were checked against
# 5.22.2; upstream has only tested 5.14.x inference).
#
# The perception head JIT-compiles its CUDA operators at run time
# (qwen_drive_perception.ops), which needs a CUDA toolkit (CUDA_HOME/nvcc) that
# matches the torch build present when the model first runs; see docs/perception.md.
RDEPEND="
	>=sci-ml/pytorch-2.8.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchvision-0.23.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-5.14.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/accelerate-1.0.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/flash-attn-2.8.0[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/causal-conv1d-1.6.2[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/flash-linear-attention-0.5.1[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=sci-ml/safetensors-0.4.5[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.24[${PYTHON_USEDEP}]
		>=dev-python/pillow-10.0.0[${PYTHON_USEDEP}]
		>=dev-python/matplotlib-3.8.0[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66[${PYTHON_USEDEP}]
		>=dev-python/pyarrow-15.0[${PYTHON_USEDEP}]
		media-libs/opencv[python,${PYTHON_USEDEP}]
	')
"

python_install_all() {
	distutils-r1_python_install_all

	# The two operators of the perception head are compiled by
	# torch.utils.cpp_extension.load() from the .cpp/.cu next to the module's
	# __file__, and setuptools ships only .py out of a package directory: put the
	# four sources where the module looks for them.
	local d
	for d in ms_deform_attn_bf16 voxel_pool; do
		python_moduleinto "qwen_drive_perception.ops.${d}.src"
		python_domodule "src/qwen_drive_perception/ops/${d}/src/"* || die
	done
}

src_install() {
	distutils-r1_src_install

	einstalldocs
	dodoc LICENSE
	docinto docs
	dodoc docs/*.md

	# The scripts the docs walk through (docs/cookbook.md). They take every input
	# path as an argument, so they work from here. The 47 MB demo scene upstream
	# ships under data/demo is deliberately not installed.
	insinto "/usr/share/${PN}"
	doins -r scripts
}
