EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Asynchronous streaming data management module for distributed training"
HOMEPAGE="https://github.com/Ascend/TransferQueue"
SRC_URI="https://github.com/Ascend/TransferQueue/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
S="${WORKDIR}/TransferQueue-${PV}"

RDEPEND="
	sci-ml/tensordict[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/hydra-core[${PYTHON_USEDEP}]
		dev-python/msgspec[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/omegaconf[${PYTHON_USEDEP}]
		dev-python/prometheus-client[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/pyzmq[${PYTHON_USEDEP}]
		dev-python/ray[${PYTHON_USEDEP}]
	')
"

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"

python_install() {
	distutils-r1_python_install
	# upstream auto-discovery picks the top-level tests/ directory up and
	# installs it into site-packages
	rm -rf "${ED}/$(python_get_sitedir)/tests" || die
}
