# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Model API: model wrappers and pipelines for inference with OpenVINO"
HOMEPAGE="
	https://github.com/openvinotoolkit/model_api/
	https://pypi.org/project/openvino-model-api/
"
SRC_URI="https://github.com/openvinotoolkit/model_api/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}"/model_api-${PV}/model_api

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream 0.4.x dropped scipy and only needs numpy, opencv, pillow and the
# OpenVINO runtime; omz-tools is a model conversion utility and is not needed
# to build or import this package.
RDEPEND="
	>=sci-ml/openvino-2025.3[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.16.6[${PYTHON_USEDEP}]
		>=media-libs/opencv-4.0[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
	')
"

# The suite downloads model weights and needs a device plus an Internet
# connection.
RESTRICT="test"
