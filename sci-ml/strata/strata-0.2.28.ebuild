# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Run a 125B-parameter MoE model on a 12 GB+ NVIDIA or AMD GPU"
HOMEPAGE="
	https://github.com/Niko1221/Strata
"
# The engine's ggml (ggml-base + ggml-cpu) is vendored in
# engine/third_party/strata-ggml (llama.cpp 3cf03257, see its UPSTREAM.md), so
# unlike 0.2.13.x no llama.cpp snapshot is needed here.
SRC_URI="
	https://github.com/Niko1221/Strata/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
"

S="${WORKDIR}/Strata-${PV}/engine"
MY_REPO="${WORKDIR}/Strata-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda"
# The ctest suite needs a real GPU (parity oracles, VRAM); the CUDA targets
# also build internal parity/bench executables that need the toolkit.
RESTRICT="test"

# zstandard reads the zstd-compressed manifest of a .strata file
# (terminal/tools/qwen4_strata_reader.py and the other converters).
RDEPEND="
	cuda? ( dev-util/nvidia-cuda-toolkit )
	dev-python/jinja2
	dev-python/numpy
	dev-python/pillow
	dev-python/psutil
	dev-python/regex
	dev-python/requests
	dev-python/textual
	dev-python/tqdm
	dev-python/truststore
	dev-python/pyyaml
	dev-python/zstandard
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	dev-build/ninja
"

inherit cmake

src_prepare() {
	cmake_src_prepare

	# The project ships no install rules (and this slim portage does not
	# auto-apply files/*.patch), so append them here -- appended rather than
	# patched in because the file's tail moves every release, which is what made
	# the one-patch-per-version files/strata-*-cmake-install.patch treadmill.
	#
	# Guarded on TARGET: which engines exist depends on the options (inkling is
	# ON by default, hy4/ling32/split are opt-in, q4-lite is not in the CMake
	# build at all, and the q36 targets appear only with a GPU backend), and the
	# list should not have to track that each release.
	cat >> CMakeLists.txt <<-'EOF' || die

	# Gentoo: install the user-facing engines; the rest are tests and benchmarks.
	foreach(_strata_bin
			strata-gguf strata-dequant strata-plan
			strata strata-device strata-load strata-concurrent strata-overlap
			strata-q36 strata-q36ref
			strata-inkling strata-hy4 strata-ling32 strata-q4-lite strata-topo
			strata-split-2 strata-split-3 strata-split-4)
		if(TARGET ${_strata_bin})
			install(TARGETS ${_strata_bin} RUNTIME DESTINATION bin)
		endif()
	endforeach()
	EOF
}

src_configure() {
	local mycmakeargs=(
		-DSTRATA_ENABLE_CUDA=$(usex cuda)
		-DSTRATA_NATIVE_EXPERTS=ON
		# On by default when tests/core is in the tree: it builds hundreds of
		# parity/bench binaries, none of which RESTRICT=test would run.
		-DSTRATA_BUILD_TESTS=OFF
	)
	# Developed on sm_120 (RTX 50); the CMake arch guard accepts >= 75
	# (RTX 20/30/40/50 series; sm_60/70 need STRATA_EXPERIMENTAL_SM60).
	if use cuda; then
		mycmakeargs+=( -DCMAKE_CUDA_ARCHITECTURES="75;80;86;89;120" )
	fi
	cmake_src_configure
}

src_install() {
	cmake_src_install

	# The terminal (launcher + CLI + control packages), the API server, the
	# chat client and the model-prep tools (Python); the CMake project ships
	# no install rules for them. Since 0.2.14 they live under terminal/
	# beside the engine/ build tree. The launcher lives in the share tree (the
	# C++ engine binary owns /usr/bin/strata): it follows its own symlink
	# to find strata.py one directory up.
	insinto /usr/share/strata/bin
	doins "${MY_REPO}/terminal/bin/strata"
	# doins drops the exec bit
	fperms +x usr/share/strata/bin/strata
	insinto /usr/share/strata
	doins "${MY_REPO}/terminal/strata.py" "${MY_REPO}/terminal/setup.py"
	# chat.py moved into tools/ and ref/ is imported by tools/dsv41
	local d
	for d in strata_cli strata_control data bench tools serve ref; do
		doins -r "${MY_REPO}/terminal/${d}"
	done
	dosym ../share/strata/bin/strata /usr/bin/strata-terminal
	dodoc "${MY_REPO}/README.md"
	# docs/ (incl. the paper/ subdir); this slim portage has no
	# doinstalldocs, dodoc -r covers it.
	dodoc -r "${MY_REPO}/docs"
}
