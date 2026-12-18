# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
# pandas and pyarrow support at most python3_14
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Train transformer language models with reinforcement learning"
HOMEPAGE="https://github.com/huggingface/trl"
SRC_URI="https://github.com/huggingface/trl/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# the upstream optional-dependencies, one USE flag each; the "kernels" extra is
# not offered because it only re-enables transformers[kernels], which the
# sci-ml/transformers ebuild does not expose as a flag
IUSE="deepspeed harbor liger math-verify openreward peft quantization vllm vlm"

RESTRICT="test"

# 1.19.0 raised the core accelerate floor to 1.12.0 and the peft extra floor to
# 0.18.0, and widened the vllm extra to "vllm>=0.23,<0.35"; that ceiling is kept
# here because the tree carries sci-ml/vllm-0.34.0, which sits inside it. The
# deepspeed extra also requires "transformers!=5.1.0", which needs no atom
# because the tree has no transformers-5.1.0.
RDEPEND="
	>=sci-ml/accelerate-1.12.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/datasets-4.7.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-0.34.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.6.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-4.56.2[${PYTHON_SINGLE_USEDEP}]
	deepspeed? ( >=sci-ml/deepspeed-0.18.6[${PYTHON_SINGLE_USEDEP}] )
	harbor? ( >=sci-ml/harbor-0.13.0[${PYTHON_SINGLE_USEDEP}] )
	liger? ( >=sci-ml/liger-kernel-0.8.2[${PYTHON_SINGLE_USEDEP}] )
	peft? ( >=sci-ml/peft-0.18.0[${PYTHON_SINGLE_USEDEP}] )
	quantization? ( >=sci-ml/bitsandbytes-0.45.2[${PYTHON_SINGLE_USEDEP}] )
	vllm? (
		>=sci-ml/vllm-0.23.0[${PYTHON_SINGLE_USEDEP}]
		<sci-ml/vllm-0.35.0[${PYTHON_SINGLE_USEDEP}]
	)
	vlm? ( >=sci-ml/torchvision-0.21.0[${PYTHON_SINGLE_USEDEP}] )
	$(python_gen_cond_dep '
		dev-python/jinja2[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.26.0[${PYTHON_USEDEP}]
		>=dev-python/packaging-20.1[${PYTHON_USEDEP}]
		>=dev-python/pandas-2.1.1[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.9.4[${PYTHON_USEDEP}]
		>=dev-python/pyarrow-21.0.0[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-6.0.1[${PYTHON_USEDEP}]
		math-verify? ( >=dev-python/math-verify-0.8.0[${PYTHON_USEDEP}] )
		openreward? ( >=dev-python/openreward-0.1.109[${PYTHON_USEDEP}] )
		vllm? (
			>=dev-python/aiohttp-3.13.3[${PYTHON_USEDEP}]
			dev-python/requests[${PYTHON_USEDEP}]
		)
		vlm? (
			=dev-python/num2words-0.5.14*[${PYTHON_USEDEP}]
			dev-python/pillow[${PYTHON_USEDEP}]
		)
	')
"

src_prepare() {
	default
	rm -rf tests examples scripts || die
}
