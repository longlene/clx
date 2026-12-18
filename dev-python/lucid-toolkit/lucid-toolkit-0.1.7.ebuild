# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
# matplotlib (plot) does not support python3_15 yet
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Modular abliteration toolkit for LLMs"
HOMEPAGE="https://github.com/fakerybakery/lucid"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="bnb fp8 gguf hf optuna plot torch vllm yaml"
REQUIRED_USE="vllm? ( torch )"

# safetensors is listed once under torch: REQUIRED_USE pulls torch in for
# vllm too, so a single mention covers both backends.
RDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/jinja2-3.1.6[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.24[${PYTHON_USEDEP}]
		fp8? ( dev-python/ml-dtypes[${PYTHON_USEDEP}] )
		gguf? ( >=dev-python/gguf-0.14[${PYTHON_USEDEP}] )
		optuna? ( >=dev-python/optuna-3.5[${PYTHON_USEDEP}] )
		plot? ( dev-python/matplotlib[${PYTHON_USEDEP}] )
		torch? ( sci-ml/safetensors[${PYTHON_USEDEP}] )
		yaml? ( dev-python/pyyaml[${PYTHON_USEDEP}] )
	')
	bnb? ( >=sci-ml/bitsandbytes-0.43[${PYTHON_SINGLE_USEDEP}] )
	hf? ( >=sci-ml/huggingface_hub-0.34[${PYTHON_SINGLE_USEDEP}] )
	torch? (
		>=sci-ml/pytorch-2.2[${PYTHON_SINGLE_USEDEP}]
		>=sci-ml/transformers-4.45[${PYTHON_SINGLE_USEDEP}]
	)
	vllm? ( >=sci-ml/vllm-0.6[${PYTHON_SINGLE_USEDEP}] )
"

# Upstream's suite uses plain unittest-style tests, no pytest plugins.
EPYTEST_PLUGINS=()
distutils_enable_tests pytest

python_test() {
	# These two parse example job files through a path relative to the CWD
	# and the sdist does not ship the examples/ directory.
	local EPYTEST_DESELECT=(
		tests/test_auto.py::TestAutoAutomation::test_gigachat4_russian_markers_and_arm_gating
		tests/test_auto.py::TestAutoAutomation::test_preset_prompt_defaults_merge_and_override
	)

	distutils-r1_python_test
}

python_install_all() {
	distutils-r1_python_install_all

	# Apache-2.0 requires the NOTICE to travel with the sources, and neither
	# file is picked up by einstalldocs.
	dodoc LICENSE NOTICE
}
