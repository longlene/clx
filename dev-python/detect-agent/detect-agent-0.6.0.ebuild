# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Detect if code is running in an AI agent or automated development environment"
HOMEPAGE="
	https://github.com/togethercomputer/detect_agent/
	https://github.com/togethercomputer/detect_agent/blob/main/CHANGELOG.md/
	https://pypi.org/project/detect-agent/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# extra not offered: dev: dev-only or author-omitted
