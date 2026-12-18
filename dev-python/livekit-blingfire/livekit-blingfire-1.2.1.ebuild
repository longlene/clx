# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=no
PYTHON_COMPAT=( python3_{13..15} )

MY_PN=livekit_blingfire
inherit distutils-r1

DESCRIPTION="Fast FST-based text normalisation for speech synthesis"
HOMEPAGE="
	https://docs.livekit.io
	https://pypi.org/project/livekit-blingfire/
"

# PyPI ships no sdist: the finite-state transducers are compiled into the
# wheels, one per interpreter version, so every PYTHON_TARGETS needs its own
# distfile and nothing is built here.
SRC_URI="
	python_targets_python3_13? (
		amd64? (
			https://files.pythonhosted.org/packages/25/94/d7170f6597361ad60dde063f80842750f1f7a57c37c5b9482d163ed6f6e0/livekit_blingfire-1.2.1-cp313-cp313-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
		)
		arm64? (
			https://files.pythonhosted.org/packages/5c/a9/6f92ad21d26a88385722e5bd635b651a190125ba3c810b2ecd7cf77ec17d/livekit_blingfire-1.2.1-cp313-cp313-manylinux_2_24_aarch64.manylinux_2_28_aarch64.whl
		)
	)
	python_targets_python3_14? (
		amd64? (
			https://files.pythonhosted.org/packages/d7/3b/4fa1da8d0a48b0c378b184dcf5a0f97f5109fd97d502a4d678513189a2ff/livekit_blingfire-1.2.1-cp314-cp314-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
		)
		arm64? (
			https://files.pythonhosted.org/packages/e5/08/81a41878d2f9ceee4d82ef2da9a97dc9188f6f11e16e89c5f61cf3473d0c/livekit_blingfire-1.2.1-cp314-cp314-manylinux_2_24_aarch64.manylinux_2_28_aarch64.whl
		)
	)
	python_targets_python3_15? (
		amd64? (
			https://files.pythonhosted.org/packages/78/1d/ab887145693490f0b756f4916d0703c6ead8fcc7b25062c0b009dbe31e42/livekit_blingfire-1.2.1-cp315-cp315-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
		)
		arm64? (
			https://files.pythonhosted.org/packages/18/cf/c9c5362cf7b60ee01deb17f25319dc88c4f436f16b94e13ddad943e1d447/livekit_blingfire-1.2.1-cp315-cp315-manylinux_2_24_aarch64.manylinux_2_28_aarch64.whl
		)
	)
"

S="${WORKDIR}"

LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
# The wheels arrive compiled and stripped from upstream's CI.
RESTRICT="binchecks strip test"

RDEPEND="${PYTHON_DEPS}"
BDEPEND="
	$(python_gen_cond_dep 'dev-python/installer[${PYTHON_USEDEP}]')
"

QA_PREBUILT="usr/lib/python*/site-packages/livekit/blingfire/*.so"

src_unpack() {
	# Installed straight out of ${DISTDIR}; there is nothing to unpack.
	:
}

python_install() {
	local cp=cp${EPYTHON#python}
	cp=${cp/./}
	local arch=x86_64
	use arm64 && arch=aarch64
	local whl="${MY_PN}-${PV}-${cp}-${cp}-manylinux_2_24_${arch}.manylinux_2_28_${arch}.whl"

	"${EPYTHON}" -m installer --destdir="${D}" "${DISTDIR}/${whl}" || die
	python_optimize
}
