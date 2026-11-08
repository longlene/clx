EAPI=8

# Upstream publishes wheel-only distributions for this project (no sdist has
# ever been uploaded to PyPI), so the prebuilt manylinux wheel is installed
# directly.  See sci-ml/tensorboard for the same approach in this overlay.
DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1


DESCRIPTION="Build helper for LiteRT-LM .task model bundles"
HOMEPAGE="https://github.com/google-ai-edge/LiteRT-LM"
SRC_URI="
	https://files.pythonhosted.org/packages/a5/60/156882ad62fcd3f987800d00e035525f3a55764f4704fcc5e2acfe672071/litert_lm_builder-0.19.1-py3-none-any.whl
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
S="${WORKDIR}"

BDEPEND="
	dev-python/wheel[${PYTHON_USEDEP}]
"

RESTRICT="test"

python_compile() {
	distutils_wheel_install "${BUILD_DIR}/install" \
		"${DISTDIR}/litert_lm_builder-${PV}-py3-none-any.whl"
}
