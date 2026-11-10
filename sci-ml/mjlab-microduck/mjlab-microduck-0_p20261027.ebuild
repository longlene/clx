# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_COMMIT="bae39f5900b318f7e87fc485c30a31213cfa14eb"

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

MY_PN="mjlab-microduck"
DESCRIPTION="RL training environments for the Microduck bipedal robot, built on mjlab"
HOMEPAGE="https://github.com/pollen-robotics/microduck_rl"
SRC_URI="https://github.com/pollen-robotics/microduck_rl/archive/${EGIT_COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/microduck_rl-${EGIT_COMMIT}"

LICENSE="Apache-2.0 CC-BY-NC-SA-4.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Tests need a CUDA GPU; the sim2real checks need the robot.
RESTRICT="test"

PATCHES=(
	# Upstream re-declares the "train" console script as a thin wrapper around
	# mjlab's own train (see train_cli.py: it is "deliberately identical"), kept
	# only because uv's RECORD bookkeeping would otherwise delete the winner of
	# the name clash.  Under Portage both files cannot own /usr/bin/train, so
	# the duplicate is dropped and mjlab owns the command.
	"${FILESDIR}/${PN}-0_p20261027-no-duplicate-train-script.patch"
)

# Upstream pins are tighter than what this tree carries (it ships warp-lang
# 1.14, mujoco 3.10, pytorch 2.15, rsl-rl-lib 5.5 on Python 3.13-3.15).  Per
# the overlay's "relax to what is in the tree" policy the bounds below keep
# upstream's lower bound and drop the upper ones; these combinations are not
# tested by upstream.  Plain Python libraries are wrapped in
# python_gen_cond_dep because this ebuild is DISTUTILS_SINGLE_IMPL=1, and only
# the packages that are themselves python-single-r1 take
# ${PYTHON_SINGLE_USEDEP}.
# Snapshot: the repository has no release tags (the only tag,
# roller-standup-v1-working, is a training milestone, not a version), so PV is
# the date of the develop head this distfile was taken from.  Upstream declares
# requires-python >=3.12,<3.13 because better-actuator-models caps there; both
# are widened in src_prepare -- the tree's PyTorch/warp-lang/mujoco stack is
# Python 3.13+, and this is not a combination upstream has run.
#
# sci-libs/onnxruntime is only imported inside publish/manifest.py to check
# exported policies, and it is capped at Python 3.14 in guru, hence the
# narrower PYTHON_COMPAT here than the rest of the stack.
src_prepare() {
	sed -i -e 's/requires-python = ">=3.12, <3.13"/requires-python = ">=3.12"/' \
		"${S}/pyproject.toml" || die

	distutils-r1_src_prepare
}

RDEPEND="
	dev-python/better-actuator-models[${PYTHON_SINGLE_USEDEP}]
	dev-python/mjlab[${PYTHON_SINGLE_USEDEP}]
	sci-ml/huggingface_hub[${PYTHON_SINGLE_USEDEP}]
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/matplotlib[${PYTHON_USEDEP}]
		dev-python/rustypot[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		>=dev-python/warp-lang-1.12[${PYTHON_USEDEP}]
		sci-libs/onnxruntime[python,${PYTHON_USEDEP}]
	')
"
# python_gen_cond_dep is needed for BDEPEND too: inside a
# DISTUTILS_SINGLE_IMPL ebuild ${PYTHON_USEDEP} is only meaningful within it.
BDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/uv-build-0.8.19[${PYTHON_USEDEP}]
	')
"
