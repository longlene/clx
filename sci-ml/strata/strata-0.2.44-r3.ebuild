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
KEYWORDS="~amd64 ~arm64"
IUSE="cuda dsv41 glimmer nemochonk"
# The per-model engines are CUDA-only in the root CMake build (glimmer and
# nemochonk FATAL_ERROR without STRATA_ENABLE_CUDA; dsv41 has a HIP path, but
# this ebuild has no HIP flag).
REQUIRED_USE="
	dsv41? ( cuda )
	glimmer? ( cuda )
	nemochonk? ( cuda )
"
# The ctest suite needs a real GPU (parity oracles, VRAM); the CUDA targets
# also build internal parity/bench executables that need the toolkit.
RESTRICT="test"

# zstandard reads the zstd-compressed manifest of a .strata file
# (terminal/tools/qwen4_strata_reader.py and the other converters).
# colorama is Windows-only in upstream requirements.txt and is not needed on Linux.
RDEPEND="
	cuda? ( dev-util/nvidia-cuda-toolkit )
	dev-python/certifi
	dev-python/charset-normalizer
	dev-python/idna
	dev-python/jinja2
	dev-python/markupsafe
	dev-python/numpy
	dev-python/pillow
	dev-python/psutil
	dev-python/regex
	dev-python/requests
	dev-python/textual
	dev-python/tqdm
	dev-python/truststore
	dev-python/pyyaml
	dev-python/urllib3
	dev-python/zstandard
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	>=dev-build/cmake-3.24
	dev-build/ninja
"

inherit cmake

src_prepare() {
	cmake_src_prepare

	# Upstream now ships an install rule for strata-inkling; append the other
	# user-facing engines here. This slim portage does not auto-apply files/*.patch,
	# and the file's tail moves every release, which is what made the
	# one-patch-per-version files/strata-*-cmake-install.patch treadmill.
	#
	# Guarded on TARGET: which engines exist depends on the options (inkling is
	# ON by default, hy4/ling32/split are opt-in, q4-lite is not in the CMake
	# build at all, and the q36 targets appear only with a GPU backend), and the
	# list should not have to track that each release.
	cat >> CMakeLists.txt <<-'EOF' || die

	# Gentoo: install the user-facing engines; the rest are tests and benchmarks.
	# ncx (src/nemochonk) is the unified NemoChonk runtime the launcher uses
	# for .strata packs and GSQ-RCO GGUFs (it passes --ram-gib/--dmtp5, which
	# the legacy strata-nemochonk does not take); install it under a
	# namespaced name.
	if(TARGET ncx)
		set_target_properties(ncx PROPERTIES OUTPUT_NAME strata-ncx)
		install(TARGETS ncx RUNTIME DESTINATION bin)
	endif()
	foreach(_strata_bin
			strata-gguf strata-dequant strata-plan
			strata strata-device strata-load strata-concurrent strata-overlap
			strata-q36 strata-q36ref
			strata-hy4 strata-ling32 strata-q4-lite strata-topo
			strata-split-2 strata-split-3 strata-split-4
			strata-glimmer strata-nemochonk strata-dsv41)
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
		# Per-model engines, OFF by default upstream. They are separate
		# add_subdirectory() projects of the root build (engine/src/<name>)
		# with no llama.cpp/ggml dependency of their own.
		-DSTRATA_BUILD_GLIMMER=$(usex glimmer)
		-DSTRATA_BUILD_NEMOCHONK=$(usex nemochonk)
		-DSTRATA_BUILD_DSV41=$(usex dsv41)
		# ncx defaults to a $ORIGIN:$ORIGIN/lib RPATH for upstream's
		# tarball layout; release packages turn it off.
		-DNCX_FLEET_RPATH=OFF
	)
	# Developed on sm_120 (RTX 50); the CMake arch guard accepts >= 75
	# (RTX 20/30/40/50 series; sm_60/70 need STRATA_EXPERIMENTAL_SM60).
	# CUDAARCHS (the variable CMake itself reads) narrows the list to the
	# local card, e.g. CUDAARCHS=89 in package.env for an RTX 40: the
	# glimmer/nemochonk kernels are compiled once per architecture.
	if use cuda; then
		local archs="75;80;86;89;120"
		mycmakeargs+=( -DCMAKE_CUDA_ARCHITECTURES="${CUDAARCHS:-${archs}}" )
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
	doins "${MY_REPO}/terminal/requirements.txt" "${MY_REPO}/terminal/requirements-monitor.txt"
	doins "${MY_REPO}/terminal/requirements-build.txt" "${MY_REPO}/terminal/requirements-dev.txt"
	doins "${MY_REPO}/terminal/requirements-nvfp4-local.txt"
	# chat.py moved into tools/ and ref/ is imported by tools/dsv41
	local d
	for d in strata_cli strata_control data bench tools serve ref; do
		doins -r "${MY_REPO}/terminal/${d}"
	done
	dosym ../share/strata/bin/strata /usr/bin/strata-terminal
	dodoc "${MY_REPO}/README.md"
	# docs/ (incl. the paper/ subdir); this slim portage has no
	# doinstalldocs, dodoc -r covers it. Upstream bench-results contains
	# pre-compressed .json.gz files; do not install them into docompress-ed dirs.
	dodoc -r "${MY_REPO}/docs"
	find "${ED}/usr/share/doc/${PF}/docs" -type f -name '*.gz' -delete || die

	# OpenRC service: one instance per run config, /etc/init.d/strata.<user>
	newinitd "${FILESDIR}"/strata.initd strata
	newconfd "${FILESDIR}"/strata.confd strata
	keepdir /etc/strata
}

pkg_postinst() {
	if use glimmer || use nemochonk || use dsv41; then
		elog "The terminal normally downloads its own engine components. To use"
		elog "the system engines, set \"exe\" in a run config to them, e.g."
		elog "  \"exe\": \"/usr/bin/strata-glimmer\""
		elog "  \"exe\": \"/usr/bin/strata-nemochonk\"  (community GGUFs)"
		elog "  \"exe\": \"/usr/bin/strata-ncx\"  (NemoChonk GSQ-RCO GGUFs and .strata packs)"
	fi
	elog "To run a model as a service, put its run config in /etc/strata/,"
	elog "set STRATA_CONFIG/STRATA_HOST/STRATA_PORT in /etc/conf.d/strata.<user>"
	elog "and: ln -s strata /etc/init.d/strata.<user>; rc-update add strata.<user>"
}
