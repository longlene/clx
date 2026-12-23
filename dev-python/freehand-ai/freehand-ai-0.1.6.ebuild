# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# google-auth, the vertex extra's dep, covers python3_12..14 in the tree, so the
# targets stop at 14 to keep USE=vertex solvable.
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Agent harness that leaves the decisions to the model, including its context"
HOMEPAGE="https://github.com/microsoft/FreeHand"
SRC_URI="https://github.com/microsoft/FreeHand/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
# The archive root keeps the repository's capitalisation.
S="${WORKDIR}/FreeHand-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# The PyPI name is freehand-ai because freehand is taken there; the command,
# the import package and the harness itself are all freehand.
IUSE="copilot vertex"

# Upstream caps anthropic below 2 because the 2.x SDK changed API-key auth, and pins
# microsoft-copilot-sdk to exactly 2.0.6; the pin is kept, its protocol types are generated.
# pillow is a hard runtime dep since 0.1.4 (image attachments); upstream's
# marker python_version >= 3.11 is always true here.
RDEPEND="
	>=dev-python/anthropic-1.13[${PYTHON_USEDEP}]
	<dev-python/anthropic-2[${PYTHON_USEDEP}]
	>=dev-python/pillow-13[${PYTHON_USEDEP}]
	dev-python/prompt-toolkit[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	copilot? ( =dev-python/microsoft-copilot-sdk-2.0.6*[${PYTHON_USEDEP}] )
	vertex? (
		dev-python/google-auth[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
	)
"
# tests run pyflakes over the tree.
BDEPEND="test? ( dev-python/pyflakes[${PYTHON_USEDEP}] )"

# markdown-it-py and pygments are imported directly but arrive through rich.
EPYTEST_PLUGINS=()
distutils_enable_tests pytest

python_test() {
	# Several tests spawn "python -m freehand" from a temporary directory, where the
	# pythonpath ini option does not reach them: the source's src/ needs to be on the
	# interpreter path of everything the test runner starts.
	local -x PYTHONPATH="${S}/src${PYTHONPATH:+:${PYTHONPATH}}"
	# The browser suite drives a real Chrome; upstream CI runs it separately with
	# --require-browser. core is everything else, skips included.
	epytest --suite=core
}
