# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=no
PYTHON_COMPAT=( python3_{13..15} )

MY_PN=livekit_local_inference
inherit distutils-r1

DESCRIPTION="On-device speech model runtime for LiveKit Agents"
HOMEPAGE="
	https://docs.livekit.io
	https://pypi.org/project/livekit-local-inference/
"

# PyPI ships no sdist: the turn detection and text-to-speech models are
# compiled into the wheels, one per interpreter version, so the fetch follows
# PYTHON_SINGLE_TARGET.  Each wheel is about 94 MB.
SRC_URI="
	python_targets_python3_13? (
		amd64? (
			https://files.pythonhosted.org/packages/34/13/2703eee3692371cc0e24e1f0708a0b08be0b1459ff8a22b161e67d4b3384/livekit_local_inference-0.3.2-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
		)
		arm64? (
			https://files.pythonhosted.org/packages/c1/01/e003e0fddfec9af987651647efea305309316169c7764c4809c211ab69b2/livekit_local_inference-0.3.2-cp313-cp313-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
		)
	)
	python_targets_python3_14? (
		amd64? (
			https://files.pythonhosted.org/packages/58/c9/48d10d39a0b603914bac66f0ca8dfb659d3d91729ffb6cdf499d67082fcb/livekit_local_inference-0.3.2-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
		)
		arm64? (
			https://files.pythonhosted.org/packages/37/fa/22379eb3a2eadd771abe56e1cdf6cb89548e4ff3d62e63bce99d440fa032/livekit_local_inference-0.3.2-cp314-cp314-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
		)
	)
	python_targets_python3_15? (
		amd64? (
			https://files.pythonhosted.org/packages/e2/80/b9221bbd516a86e59c20da9f00d8c2f83625a2b945175657fc4ddcec84c9/livekit_local_inference-0.3.2-cp315-cp315-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
		)
		arm64? (
			https://files.pythonhosted.org/packages/30/64/1aa0f0604424f1d0c644cf36bbd30393ab22d6ed046920e4566071ae21d3/livekit_local_inference-0.3.2-cp315-cp315-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
		)
	)
"

S="${WORKDIR}"

LICENSE="Apache-2.0 LiveKit-Model"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="binchecks strip test"

RDEPEND="${PYTHON_DEPS}"
BDEPEND="
	$(python_gen_cond_dep 'dev-python/installer[${PYTHON_USEDEP}]')
"

QA_PREBUILT="usr/lib/python*/site-packages/livekit/local_inference/*.so"

src_unpack() {
	# Installed straight out of ${DISTDIR}; there is nothing to unpack.
	:
}

python_install() {
	local cp=cp${EPYTHON#python}
	cp=${cp/./}
	local arch=x86_64
	use arm64 && arch=aarch64
	local whl="${MY_PN}-${PV}-${cp}-${cp}-manylinux_2_27_${arch}.manylinux_2_28_${arch}.whl"

	"${EPYTHON}" -m installer --destdir="${D}" "${DISTDIR}/${whl}" || die
	python_optimize
}
