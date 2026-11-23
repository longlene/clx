# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="RL environments for LLMs implemented with the Gymnasium API"
HOMEPAGE="https://github.com/NovaSky-AI/SkyRL"
# Upstream renamed its monorepo tags for the 0.4.x releases (skyrl-v0.4.0,
# skyrl_train-v0.4.0 -- there is no skyrl_gym-v0.4.0 any more), so this is
# taken from the PyPI sdist, which ships the skyrl_gym package on its own.

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/func-timeout[${PYTHON_USEDEP}]
	dev-python/omegaconf[${PYTHON_USEDEP}]
	dev-python/pandas[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"
RESTRICT="test"
