# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
# upstream supports >=3.11; the tree targets 3.13 and up
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1

# PyPI spells this release 0.1.0a15, which is 0.1.0_alpha15 in Gentoo.
MY_PV="${PV/_alpha/a}"
MY_P="${PN}-${MY_PV}"

DESCRIPTION="Train a local model from how you use it, on idle compute"
HOMEPAGE="https://github.com/sous-labs/songe"
SRC_URI="https://github.com/sous-labs/songe/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}"

# OFL-1.1 for the fonts bundled under songe/ui (Syne, IBM Plex Mono, Outfit).
LICENSE="Apache-2.0 OFL-1.1"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# torch pulls the backend used for training and GGUF conversion; cuda adds the
# NVIDIA-side helpers, while the wheel itself is picked by sci-ml/pytorch's own
# USE flags. Upstream's rocm extra is plain "songe[torch]" with nothing added,
# so it needs no flag of its own.
#
# torch is on by default because REQUIRED_USE below ties cuda to it and this box
# (like many) carries cuda in the global USE: with torch off by default, a plain
# "emerge sci-ml/songe" on such a system would fail the constraint instead of
# installing.
IUSE="cuda +torch"
REQUIRED_USE="cuda? ( torch )"

# Upstream caps every dependency (packaging<27, httpx<1, starlette<2,
# textual<9, uvicorn<1, gguf<1, jsonschema<5, psutil<8, rich<16, lmstudio<2,
# torch<3, transformers<6, peft<1, accelerate<2, safetensors<1,
# sentencepiece<1, protobuf<8) and this alpha tracks those APIs closely, so the
# caps are kept here.
#
# mlx and mlx-lm are dropped: upstream marks both
# "sys_platform == 'darwin' and platform_machine == 'arm64'", so they never
# apply to the ~amd64/~arm64 Linux targets of this ebuild.
#
# pytorch, transformers, peft, accelerate and bitsandbytes are single-impl in
# this tree and must be listed plainly; everything else is multi-impl and has to
# go through python_gen_cond_dep, or portage demands python_single_target_*
# flags those packages do not carry.
RDEPEND="
	torch? (
		>=sci-ml/accelerate-1[${PYTHON_SINGLE_USEDEP}]
		<sci-ml/accelerate-2[${PYTHON_SINGLE_USEDEP}]
		>=sci-ml/peft-0.21[${PYTHON_SINGLE_USEDEP}]
		<sci-ml/peft-1[${PYTHON_SINGLE_USEDEP}]
		>=sci-ml/pytorch-2.11[${PYTHON_SINGLE_USEDEP}]
		<sci-ml/pytorch-3[${PYTHON_SINGLE_USEDEP}]
		>=sci-ml/transformers-5.22.2[${PYTHON_SINGLE_USEDEP}]
		<sci-ml/transformers-6[${PYTHON_SINGLE_USEDEP}]
	)
	cuda? (
		>=sci-ml/bitsandbytes-0.45[${PYTHON_SINGLE_USEDEP}]
	)
	$(python_gen_cond_dep '
		>=dev-python/gguf-0.19[${PYTHON_USEDEP}]
		<dev-python/gguf-1[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.28[${PYTHON_USEDEP}]
		<dev-python/httpx-1[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-4.26[${PYTHON_USEDEP}]
		<dev-python/jsonschema-5[${PYTHON_USEDEP}]
		>=dev-python/lmstudio-1.5[${PYTHON_USEDEP}]
		<dev-python/lmstudio-2[${PYTHON_USEDEP}]
		>=dev-python/packaging-24.2[${PYTHON_USEDEP}]
		<dev-python/packaging-27[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.9[${PYTHON_USEDEP}]
		<dev-python/psutil-8[${PYTHON_USEDEP}]
		>=dev-python/rich-15[${PYTHON_USEDEP}]
		<dev-python/rich-16[${PYTHON_USEDEP}]
		>=dev-python/starlette-0.49[${PYTHON_USEDEP}]
		<dev-python/starlette-2[${PYTHON_USEDEP}]
		>=dev-python/textual-6.12[${PYTHON_USEDEP}]
		<dev-python/textual-9[${PYTHON_USEDEP}]
		>=dev-python/uvicorn-0.38[${PYTHON_USEDEP}]
		<dev-python/uvicorn-1[${PYTHON_USEDEP}]
		cuda? (
			>=dev-python/nvidia-ml-py-12[${PYTHON_USEDEP}]
		)
		torch? (
			>=dev-python/protobuf-5[${PYTHON_USEDEP}]
			<dev-python/protobuf-8[${PYTHON_USEDEP}]
			>=sci-ml/safetensors-0.5[${PYTHON_USEDEP}]
			<sci-ml/safetensors-1[${PYTHON_USEDEP}]
			>=sci-ml/sentencepiece-0.2[${PYTHON_USEDEP}]
			<sci-ml/sentencepiece-1[${PYTHON_USEDEP}]
		)
	')
"

# test extra deps are multi-impl packages too.
BDEPEND="
	test? (
		$(python_gen_cond_dep '
			>=dev-python/numpy-1.26[${PYTHON_USEDEP}]
			>=dev-python/pytest-asyncio-1[${PYTHON_USEDEP}]
			>=dev-python/pytest-timeout-2.3[${PYTHON_USEDEP}]
		')
	)
"

distutils_enable_tests pytest

# [tool.pytest.ini_options] asks for "-p platform_checks" with
# pythonpath = [".github/ci"]; the plugin has to be importable before pytest
# reads the ini file, hence the explicit PYTHONPATH.
src_test() {
	PYTHONPATH="${S}/.github/ci${PYTHONPATH:+:${PYTHONPATH}}" \
		distutils-r1_src_test
}
