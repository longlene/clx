# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Train, Evaluate, Optimize, Deploy Computer Vision Models via OpenVINO"
HOMEPAGE="https://github.com/openvinotoolkit/training_extensions"
SRC_URI="
	https://github.com/openvinotoolkit/training_extensions/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
"

# Upstream renamed the repository contents: tag 2.6.0 unpacks to geti-2.6.0
# and the otx python distribution (its otx.__version__ is 2.6.0) lives under
# lib/; backend/ is a separate geti-tune project that is not packaged.
S="${WORKDIR}"/geti-${PV}/lib

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# lightning and timm are themselves single-implementation (torch) packages, so
# they are listed with PYTHON_SINGLE_USEDEP instead of going through
# python_gen_cond_dep, which would demand python_targets_* flags they lack.
RDEPEND="${DEPEND}
	>=sci-ml/openvino-2025.2[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/openvino-model-api-0.3.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/nncf-2.17.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/datumaro-1.10.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/anomalib-1.1.3[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchmetrics-1.6.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/lightning-2.4.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/timm-1.0.3[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorchcv-0.0.67[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.5.1[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=sci-ml/onnx-1.17.0[${PYTHON_USEDEP}]
		>=sci-ml/onnxconverter-common-1.14.0[${PYTHON_USEDEP}]
		>=dev-python/omegaconf-2.3.0[${PYTHON_USEDEP}]
		>=dev-python/rich-13.9.4[${PYTHON_USEDEP}]
		>=dev-python/jsonargparse-4.30.0[${PYTHON_USEDEP}]
		>=dev-python/psutil-6.1.1[${PYTHON_USEDEP}]
		>=dev-python/ftfy-6.3.1[${PYTHON_USEDEP}]
		>=dev-python/regex-2024.11.6[${PYTHON_USEDEP}]
		>=dev-python/docstring-parser-0.16[${PYTHON_USEDEP}]
		>=dev-python/rich-argparse-1.7.0[${PYTHON_USEDEP}]
		>=dev-python/importlib-resources-6.5.2[${PYTHON_USEDEP}]
		>=dev-python/einops-0.8.0[${PYTHON_USEDEP}]
		>=sci-ml/decord2-3.3.0[${PYTHON_USEDEP}]
		>=dev-python/typeguard-4.3[${PYTHON_USEDEP}]
		>=dev-python/numba-0.60.0[${PYTHON_USEDEP}]
	')
"
#	>=sci-ml/openvino-dev-2024.6[${PYTHON_SINGLE_USEDEP}]
#BDEPEND="
#	test? (
#	)
#"

#distutils_enable_tests pytest
RESTRICT="test"
