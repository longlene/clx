EAPI=8

# Upstream publishes wheel-only distributions for this project (no sdist has
# ever been uploaded to PyPI), so the prebuilt manylinux wheel is installed
# directly.  See sci-ml/tensorboard for the same approach in this overlay.
DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1


DESCRIPTION="Tokenspeed's fork of Triton, including the experimental gluon language"
HOMEPAGE="https://github.com/triton-lang/triton"
MY_PV="3.9.10.post20261028"
SRC_URI="
	amd64? (
		https://files.pythonhosted.org/packages/98/87/a42554a9f36a321eee01b98cb6195a1424b1dd3c01b9fca13a61590988c6/tokenspeed_triton-${MY_PV}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	)
	arm64? (
		https://files.pythonhosted.org/packages/17/4e/fdb7a9bae0467ddda16e9c5b2eddcf04585621362ebd1ff0c9caf734055e/tokenspeed_triton-${MY_PV}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
	)
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
S="${WORKDIR}"

RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/wheel[${PYTHON_USEDEP}]
"

RESTRICT="strip test"

python_compile() {
	local myarch=${ARCH/amd64/x86_64}
	myarch=${myarch/arm64/aarch64}
	distutils_wheel_install "${BUILD_DIR}/install" \
		"${DISTDIR}/tokenspeed_triton-${MY_PV}-cp312-abi3-manylinux_2_27_${myarch}.manylinux_2_28_${myarch}.whl"
}
