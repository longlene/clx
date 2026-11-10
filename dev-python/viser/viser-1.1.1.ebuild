# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit pypi distutils-r1

DESCRIPTION="3D visualization library with a browser client, written in Python"
HOMEPAGE="https://github.com/nerfstudio-project/viser"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Upstream tests drive the browser client through playwright/node.
RESTRICT="test"

# The PyPI sdist ships the web client already built: the whole app is inlined
# into src/viser/client/build/index.html (818 KiB), so nothing here needs node
# or npm at build time.  The viser-build-client console script is the build
# command for developers, not something src_compile has to run.
RDEPEND="
	>=dev-python/gdown-4.6.6[${PYTHON_USEDEP}]
	>=dev-python/imageio-2[${PYTHON_USEDEP}]
	>=dev-python/msgspec-0.18.6[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	>=dev-python/rich-13.3.3[${PYTHON_USEDEP}]
	dev-python/tqdm[${PYTHON_USEDEP}]
	>=dev-python/trimesh-3.21.7[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4[${PYTHON_USEDEP}]
	>=dev-python/websockets-13.1[${PYTHON_USEDEP}]
	dev-python/zstandard[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatchling[${PYTHON_USEDEP}]
"
