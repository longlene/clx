# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

DESCRIPTION="Family of small decision models with a TypeSafe System One-compatible server"
HOMEPAGE="https://github.com/jaredpalmer/kev"
SRC_URI="https://github.com/jaredpalmer/kev/archive/refs/tags/kev-${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/kev-kev-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+cuda +serve test"
REQUIRED_USE="test? ( serve )"

# Upstream caps torch at <2.9 and requires-python at <3.14 because it installs
# PyPI wheels; here the tree's pytorch decides. The MLX backend (kev.mlx_model)
# is gated on sys_platform=='darwin' in the serve extra, so it is not a dep.
# transformers 5.19 changed the hybrid-Qwen3.5 cache interface (the layer now
# calls get_conv_state/get_recurrent_state/is_recording_past instead of testing
# has_previous_state and indexing cache.layers[i]), which broke
# kev.shared_prefix.Prefix mid-forward; the patch adds the new duck-typed reads
# and both interfaces were tested (5.18.0 and 5.22.2).
RDEPEND="
	sci-ml/accelerate[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/datasets-3.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/huggingface_hub[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/peft-0.21[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.6[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-5.17[${PYTHON_SINGLE_USEDEP}]
	cuda? ( sci-ml/flash-linear-attention[${PYTHON_SINGLE_USEDEP}] )
	$(python_gen_cond_dep '
		>=dev-python/numpy-2.5.3[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.9[${PYTHON_USEDEP}]
		serve? (
			>=dev-python/fastapi-0.115[${PYTHON_USEDEP}]
			>=dev-python/uvicorn-0.30[${PYTHON_USEDEP}]
		)
	')
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	# The kev-1.0 tag versions the model family; pyproject.toml still carries the
	# pre-release 0.1.0, so make the installed dist metadata match PV.
	sed -i -e "/^version = /s|\"[^\"]*\"|\"${PV}\"|" pyproject.toml || die
	eapply "${FILESDIR}/${PN}-${PV}-transformers-cache-api.patch"
	eapply "${FILESDIR}/${PN}-${PV}-mlx-darwin-only.patch"

	distutils-r1_src_prepare
}

python_test() {
	# None of these tests needs a GPU and the ones that probe devices pick one up
	# from the environment; keep them on CPU so a busy GPU cannot fail the build.
	local -x CUDA_VISIBLE_DEVICES=""

	local tests=(
		tests/test_conventions.py
		tests/test_generators.py
		tests/test_skill_scripts.py
		tests/test_unit.py
	)

	# The rest of tests/ is not offline: test_api.py is marked `server` and needs a
	# running kev.serve, and test_model, test_research, test_rounds and
	# test_{breadth,hard,devtools,documents,longdoc}_v1 download checkpoints and
	# eval suites from the Hub. test_mlx.py is the Apple Silicon backend.
	EPYTEST_DESELECT+=(
		# upstream-only bookkeeping test: runs git ls-files over the checkout
		tests/test_conventions.py::test_private_suites_keep_their_partitions_out_of_git

		# the Modal cloud deploy path (modal_app.py imports the unpublished-to-
		# Gentoo `modal` client, upstream's pinned dev dependency)
		tests/test_unit.py::test_pull_leaves_full_weights_and_resume_points_on_the_volume
		tests/test_unit.py::test_full_weight_trial_failures_are_returned_and_seen
		tests/test_unit.py::test_full_weight_studies_spawn_without_modal_retries
		tests/test_unit.py::test_admit_study_turns_modal_retries_off
		tests/test_unit.py::test_continue_full_trial_spawns_counted_attempts_one_at_a_time
		tests/test_unit.py::test_continue_full_trial_records_the_attempt_before_its_spawn
		tests/test_unit.py::test_a_pending_attempt_is_adopted_from_its_lease_or_abandoned_once_stale
		tests/test_unit.py::test_continue_full_trial_waits_for_the_old_containers_lease
		tests/test_unit.py::test_continue_full_trial_refuses_a_call_that_did_not_time_out
		tests/test_unit.py::test_an_attempt_refuses_while_another_attempts_lease_is_fresh
		tests/test_unit.py::test_two_attempts_claiming_at_once_one_loses
		tests/test_unit.py::test_a_refused_attempt_touches_nothing
		tests/test_unit.py::test_resume_points_are_committed_as_they_complete
		tests/test_unit.py::test_snapshots_are_committed_as_they_complete
		tests/test_unit.py::test_mirror_uploads_complete_checkpoints_to_a_private_repo_only
		tests/test_unit.py::test_committed_snapshots_and_the_final_checkpoint_are_mirrored

		# world size 2 goes through torch.distributed.run and needs PyTorch's gloo
		# backend (sci-ml/pytorch[distributed,gloo])
		tests/test_unit.py::test_fsdp2_ranks_train_what_one_process_trains
		tests/test_unit.py::test_resume_is_bit_identical[2-gate1]
		tests/test_unit.py::test_resume_is_bit_identical[2-gate3]
		tests/test_unit.py::test_resume_is_bit_identical[2-gate5]
		tests/test_unit.py::test_snapshots_are_checkpoints_kept_and_completed_on_resume[2]
	)

	epytest "${tests[@]}"
}

python_install_all() {
	distutils-r1_python_install_all

	# einstalldocs does not pick up a top-level LICENSE
	dodoc LICENSE

	docinto model-cards
	dodoc docs/model-cards/*.md
	docinto releases
	dodoc docs/releases/kev-1.0.md
}
