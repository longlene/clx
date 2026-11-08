EAPI=8

# Upstream publishes wheel-only distributions for this project (no sdist has
# ever been uploaded to PyPI), so the prebuilt manylinux wheel is installed
# directly.  See sci-ml/tensorboard for the same approach in this overlay.
DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1


DESCRIPTION="LiteRT Converter: convert JAX and PyTorch models to the LiteRT format"
HOMEPAGE="https://ai.google.dev/edge/litert"
SRC_URI="
	amd64? (
		https://files.pythonhosted.org/packages/97/eb/b9cbc19fbf61b98b083c41777f1ac831c439011baab864e1ff2efb812f51/litert_converter-0.5.0-cp313-cp313-manylinux_2_27_x86_64.whl
		https://files.pythonhosted.org/packages/06/e3/775ccf2e64472e9cd4bdf71a071162f3fe67d119e5bfc79be8a612de03d8/litert_converter-0.5.0-cp314-cp314-manylinux_2_27_x86_64.whl
	)
"

LICENSE="Apache-2.0"
SLOT="0"
# upstream ships manylinux wheels for x86_64 only
KEYWORDS="~amd64"
S="${WORKDIR}"

RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/wheel[${PYTHON_USEDEP}]
"

RESTRICT="strip test"

python_compile() {
	local ctag=cp${EPYTHON#python}; ctag=${ctag//[._]/}
	distutils_wheel_install "${BUILD_DIR}/install" \
		"${DISTDIR}/litert_converter-${PV}-${ctag}-${ctag}-manylinux_2_27_x86_64.whl"
}
