# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="The official Python library for the together API"
HOMEPAGE="
	https://docs.together.ai/
	https://github.com/togethercomputer/together-py/
	https://github.com/togethercomputer/together-py/blob/main/CHANGELOG.md/
	https://pypi.org/project/together/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="aiofiles aiohttp realtime"

# `tinker` names PyPI tinker, which has nothing to do with
# sci-chemistry/tinker that a name lookup finds, and `cli` needs
# dev-python/questionary, not packaged here.
# extra not offered: pyarrow: not packaged here (dev-python/pyarrow-stubs)

RDEPEND="
	dev-python/anyio[${PYTHON_USEDEP}]
	dev-python/cyclopts[${PYTHON_USEDEP}]
	dev-python/detect-agent[${PYTHON_USEDEP}]
	dev-python/distro[${PYTHON_USEDEP}]
	dev-python/filelock[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	dev-python/sniffio[${PYTHON_USEDEP}]
	dev-python/tomli[${PYTHON_USEDEP}]
	>=dev-python/types-pyyaml-6.0.12.20250915[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
	aiofiles? (
		>=dev-python/aiofiles-25.0.0[${PYTHON_USEDEP}]
		dev-python/types-aiofiles[${PYTHON_USEDEP}]
	)
	aiohttp? (
		dev-python/aiohttp[${PYTHON_USEDEP}]
		>=dev-python/httpx-aiohttp-0.1.9[${PYTHON_USEDEP}]
	)
	realtime? (
		dev-python/websockets[${PYTHON_USEDEP}]
	)
"
