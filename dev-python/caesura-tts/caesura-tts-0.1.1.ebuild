# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

DESCRIPTION="Speech synthesis with fillers, pauses and liveliness on a dial"
HOMEPAGE="https://manifestro.io/models/caesura https://github.com/Manifestro/caesura"
SRC_URI="https://github.com/Manifestro/caesura/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# the repository is named caesura while the distribution is caesura-tts
S="${WORKDIR}/caesura-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/pytorch-2.4[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-4.45[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/g2p-en-2.1[${PYTHON_USEDEP}]
		>=dev-python/inflect-7[${PYTHON_USEDEP}]
		>=dev-python/nltk-3.8[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.26[${PYTHON_USEDEP}]
	')
"

python_install_all() {
	distutils-r1_python_install_all

	# Apache-2.0 requires the NOTICE to travel with the sources, and neither
	# file is picked up by einstalldocs.
	dodoc LICENSE NOTICE
}
