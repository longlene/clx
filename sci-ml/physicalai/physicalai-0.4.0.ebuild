# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Lightweight runtime for physical AI inference"
HOMEPAGE="https://github.com/openvinotoolkit/physicalai"
SRC_URI="https://github.com/openvinotoolkit/physicalai/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="test"

# 0.4.0 adds huggingface-hub and raises the openvino/transformers floors.
# Two upstream ceilings are dropped because they only pin against releases
# older than this tree carries (huggingface-hub <2 against huggingface_hub
# 2.x, transformers <5.16 against 5.17 and newer). Two other floors cannot be
# raised yet: upstream wants jsonargparse >=4.50 and pynokhwa ==0.1.4, while
# this tree has jsonargparse 4.35.0 and pynokhwa 0.1.2.
RDEPEND="
	dev-python/jsonargparse[${PYTHON_USEDEP}]
	dev-python/loguru[${PYTHON_USEDEP}]
	dev-python/num2words[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/pynokhwa[${PYTHON_USEDEP}]
	dev-python/pyturbojpeg[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
	media-libs/opencv[python,${PYTHON_USEDEP}]
	sci-libs/onnxruntime[python,${PYTHON_USEDEP}]
	>=sci-ml/huggingface_hub-0.34
	>=sci-ml/openvino-2026.4.0
	sci-ml/openvino-tokenizers
	>=sci-ml/safetensors-0.4.3[${PYTHON_USEDEP}]
	>=sci-ml/transformers-5.15.1
"

# Upstream's build backend is hatchling with the hatch-vcs version source, so
# git is part of the build-time toolchain even though the version is supplied
# through the environment below.
BDEPEND="
	>=dev-python/hatchling-1.26[${PYTHON_USEDEP}]
	>=dev-python/hatch-vcs-0.4[${PYTHON_USEDEP}]
	dev-vcs/git
"

src_prepare() {
	default

	# [tool.hatch.version] uses source = "vcs" with a v-prefixed tag pattern, and
	# a release archive carries no .git, so hatch fails with an empty version.
	# setuptools_scm (used through hatch-vcs) takes the version from the
	# environment instead.
	export SETUPTOOLS_SCM_PRETEND_VERSION="${PV}"
}
