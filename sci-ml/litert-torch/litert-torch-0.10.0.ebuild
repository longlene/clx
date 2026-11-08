EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Convert and run PyTorch models with LiteRT"
HOMEPAGE="https://github.com/google-ai-edge/litert-torch"
SRC_URI="https://github.com/google-ai-edge/litert-torch/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
S="${WORKDIR}/litert-torch-${PV}"

RDEPEND="
	>=sci-ml/pytorch-2.4[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchao[${PYTHON_SINGLE_USEDEP}]
	sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/absl-py[${PYTHON_USEDEP}]
		dev-python/fire[${PYTHON_USEDEP}]
		dev-python/jax[${PYTHON_USEDEP}]
		dev-python/jaxtyping[${PYTHON_USEDEP}]
		dev-python/kagglehub[${PYTHON_USEDEP}]
		dev-python/multipledispatch[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		dev-python/tabulate[${PYTHON_USEDEP}]
		sci-ml/ai-edge-litert[${PYTHON_USEDEP}]
		>=sci-ml/ai-edge-quantizer-0.10.0 <sci-ml/ai-edge-quantizer-0.11[${PYTHON_USEDEP}]
		>=sci-ml/litert-converter-0.5 <sci-ml/litert-converter-0.6[${PYTHON_USEDEP}]
		>=sci-ml/litert-lm-builder-0.18[${PYTHON_USEDEP}]
		sci-ml/safetensors[${PYTHON_USEDEP}]
		sci-ml/sentencepiece[${PYTHON_USEDEP}]
	')
"

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"
