# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Speech recognition toolkit built on ONNX models"
HOMEPAGE="
	https://github.com/istupakov/onnx-asr
	https://pypi.org/project/onnx-asr/
"

S="${WORKDIR}/onnx_asr-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="cpu gpu hub"

# Upstream declares no runtime provider: onnx-asr loads whichever ONNX Runtime
# build is importable, so cpu and gpu pick between the CPU and the CUDA build.
RDEPEND="
	>=dev-python/numpy-1.23.5[${PYTHON_USEDEP}]
	cpu? ( >=sci-libs/onnxruntime-1.18.1[python,${PYTHON_USEDEP}] )
	gpu? ( >=sci-libs/onnxruntime-gpu-1.18.1[${PYTHON_USEDEP}] )
	hub? ( >=sci-ml/huggingface_hub-0.25.0[${PYTHON_USEDEP}] )
"

# The upstream hatch hook (hatch_build.py) compiles the ONNX feature extractors
# into the wheel, which needs numpy and onnxscript at build time; upstream lists
# them in a "build" dependency group that PEP 517 does not read.
BDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/numpy-2.4.6[${PYTHON_USEDEP}]
		>=sci-ml/onnxscript-0.7.2[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"
