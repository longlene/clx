# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..15} )
DISTUTILS_USE_PEP517=hatchling
inherit distutils-r1

COMMIT="b5069aaffa1f9a994ba67c66fd834dbce680eddc"
DESCRIPTION="Hand-built transformer whose weights execute CHIP-8 programs"
HOMEPAGE="https://github.com/divagr18/qwenputer"
SRC_URI="https://github.com/divagr18/qwenputer/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/qwenputer-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="play test"
RESTRICT="!test? ( test )"

RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	play? ( dev-python/pygame[${PYTHON_USEDEP}] )
"
BDEPEND="test? ( dev-python/pytest[${PYTHON_USEDEP}] )"

python_test() {
	# Every "circuit" test materialises the whole transformer and replays a
	# program through it (test_q35_overlay.py::test_circuit_is_unchanged took
	# eight minutes on its own), and the three fuzz tests generate random
	# programs; the full suite does not finish in forty minutes.  Upstream CI
	# runs them; a build runs the emulator, IR and macro tests.  The nine
	# test_roms cases want roms/test/{3-corax+,4-flags,5-quirks}.ch8, which the
	# archive does not contain, and qwen_values_change_nothing replays every
	# trace through the same overlaid-circuit fixture for each scale factor.
	#
	# Two whole modules need assets that are not in the archive: tests/test_hf.py
	# exports from hf/ (a Qwen3.5 checkpoint directory) and tests/test_q35_store.py
	# builds a Vocab through default_tokenizer(), which wants a Qwen3.5
	# tokenizer.json pointed at by $QWEN_TOKENIZER or sitting in dist/<ckpt>/.
	epytest -p no:cacheprovider \
		--ignore=tests/test_hf.py \
		--ignore=tests/test_q35_store.py \
		-k "not circuit and not fuzz and not test_roms and not qwen_values"
}

# Upstream extras:
#
#   play = ["pygame>=2.5"]
#	 chipformer/ref/play.py imports pygame inside main(), so it is USE=play and
#	 off by default (pygame is in the tree, but playing needs a display).
#   hf = ["torch>=2.14.1", "transformers>=5.19.0"]
#	 used by chipformer/hf_export.py (torch/transformers/huggingface_hub are
#	 imported at line 134, not at module scope).  Neither sci-libs/torch nor
#	 dev-python/transformers nor dev-python/safetensors exist in this tree, so
#	 the extra stays unpackaged rather than shipping a USE flag that cannot
#	 resolve.  The pyproject core requirement on safetensors is likewise only
#	 used by the research/ and experimental/ trees.
#
# The games/ ROM collection is not installed either: it is a download artifact
# (python -m chipformer.games build) whose licenses are a CC0 plus Revival
# Studios "freely distributable" mix, and hatchling only packages chipformer/.
