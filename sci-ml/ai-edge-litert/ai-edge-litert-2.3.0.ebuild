EAPI=8

# Upstream publishes wheel-only distributions for this project (no sdist has
# ever been uploaded to PyPI), so the prebuilt manylinux wheel is installed
# directly.  See sci-ml/tensorboard for the same approach in this overlay.
DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1


DESCRIPTION="LiteRT: Google's runtime for on-device machine learning models"
HOMEPAGE="https://ai.google.dev/edge/litert"
PYTAGS="cp313 cp314"
SRC_URI="
	amd64? (
		https://files.pythonhosted.org/packages/81/5f/24ee5e5f52c2fbf02801b557c4a29043b0070eb75cb32569ffe1d4bbb48a/ai_edge_litert-2.3.0-cp313-cp313-manylinux_2_27_x86_64.whl
		https://files.pythonhosted.org/packages/38/58/087131ec133c1b69eaf393fdcedc11a128296c94d7d31f7638edfe9ef76d/ai_edge_litert-2.3.0-cp314-cp314-manylinux_2_27_x86_64.whl
	)
	arm64? (
		https://files.pythonhosted.org/packages/b2/ad/234674ab4781ff1822c26794488b5640512bc61011a6b3490bfecdc46aa1/ai_edge_litert-2.3.0-cp313-cp313-manylinux_2_27_aarch64.whl
		https://files.pythonhosted.org/packages/3b/16/49b1997efd47ac188c8eb23473c328ad9e2ddb4dd1f14bb44628074aa169/ai_edge_litert-2.3.0-cp314-cp314-manylinux_2_27_aarch64.whl
	)
"

LICENSE="Apache-2.0"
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
	# EPYTHON looks like python3.14; ARCH is the Gentoo name (amd64/arm64)
	local ctag=cp${EPYTHON#python}; ctag=${ctag//[._]/}
	local myarch=${ARCH/amd64/x86_64}
	myarch=${myarch/arm64/aarch64}
	distutils_wheel_install "${BUILD_DIR}/install" \
		"${DISTDIR}/ai_edge_litert-${PV}-${ctag}-${ctag}-manylinux_2_27_${myarch}.whl"
}
