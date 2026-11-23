# Copyright 2024 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# EAPI 8 requires the backend to be named explicitly; this release builds
# through setup.py.
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Creating, organizing & sharing visualizations of live, rich data"
HOMEPAGE="
	https://github.com/fossasia/visdom
	https://github.com/facebookresearch/visdom
"
SRC_URI="https://github.com/fossasia/visdom/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

# The Lua/Torch7 side of visdom is not packaged any more (sci-ml/torch7,
# sci-ml/torchnet, sci-ml/torch-image, dev-lua/{luaffi,torch-paths} do not
# exist in any configured repo), so the lua USE and its dependencies are gone;
# the Python server and client are all that is buildable.
RDEPEND="
	>=dev-python/numpy-1.8[${PYTHON_USEDEP}]
	dev-python/pillow[${PYTHON_USEDEP}]
	dev-python/pyglet[${PYTHON_USEDEP}]
	dev-python/pyzmq[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/six[${PYTHON_USEDEP}]
	dev-python/tornado[${PYTHON_USEDEP}]
	dev-python/torchfile[${PYTHON_USEDEP}]
	dev-python/websocket-client[${PYTHON_USEDEP}]
	dev-python/scipy[${PYTHON_USEDEP}]
	dev-python/torchfile[${PYTHON_USEDEP}]
"
