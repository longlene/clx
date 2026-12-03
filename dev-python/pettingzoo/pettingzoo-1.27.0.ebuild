# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# Upstream caps requires-python at <3.15.
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Standard API for multi-agent reinforcement learning environments"
HOMEPAGE="https://github.com/Farama-Foundation/PettingZoo"
SRC_URI="https://github.com/Farama-Foundation/PettingZoo/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/PettingZoo-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/gymnasium-1.0.0[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"

# The suite walks every registered environment (all_parameter_combs_test,
# print_test, doc_examples_test), which needs the optional backends of the
# atari, classic, butterfly and sisl extras: multi_agent_ale_py, rlcard,
# pymunk and open_spiel. Only the core is packaged here.
RESTRICT="test"
