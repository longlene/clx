# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="GenAI Python SDK"
HOMEPAGE="
	https://pypi.org/project/google-genai/
	https://github.com/googleapis/python-genai
"

# 3.x ships as an sdist on PyPI; the 1.70.0 ebuild uses the GitHub archive and
# needs a build patch that does not apply here.
LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/anyio-4.8.0[${PYTHON_USEDEP}]
	>=dev-python/distro-1.7.0[${PYTHON_USEDEP}]
	>=dev-python/google-auth-2.56.0[${PYTHON_USEDEP}]
	>=dev-python/httpx2-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.12.5[${PYTHON_USEDEP}]
	>=dev-python/requests-2.28.1[${PYTHON_USEDEP}]
	dev-python/sniffio[${PYTHON_USEDEP}]
	>=dev-python/tenacity-8.2.3[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.14.0[${PYTHON_USEDEP}]
	>=dev-python/websockets-13.0.0[${PYTHON_USEDEP}]
"

src_prepare() {
	# The sdist's [build-system] lists requires but names no build-backend,
	# which distutils-r1 refuses to guess.  setuptools.build_meta is what pip
	# picks when the key is absent.
	sed -i -e '/^\[build-system\]$/a build-backend = "setuptools.build_meta"' pyproject.toml || die
	distutils-r1_src_prepare
}
