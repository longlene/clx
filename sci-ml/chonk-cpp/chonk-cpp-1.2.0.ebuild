# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# chonk.cpp ships no library of its own: it is a patch set for llama.cpp at a
# pinned base commit (MoE expert VRAM caching + PCIe overlap) plus a Python
# launcher. The package builds that llama.cpp fork and installs its CUDA
# binaries under their own name, blocking sci-ml/llama-cpp to avoid the
# llama-server name collision.
LLAMA_COMMIT="80ca635e13fe0baadbb82861e5937b0400ce7ba2"

inherit cmake

DESCRIPTION="MoE expert VRAM cache and PCIe transfer overlap extensions for llama.cpp"
HOMEPAGE="https://github.com/V3sr/chonk.cpp"
SRC_URI="
	https://github.com/V3sr/chonk.cpp/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/ggml-org/llama.cpp/archive/${LLAMA_COMMIT}.tar.gz -> llama.cpp-${LLAMA_COMMIT}.tar.gz
"
S="${WORKDIR}/llama.cpp-${LLAMA_COMMIT}"

LICENSE="MIT LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"

# chonk.cpp's own docs pin CUDA 12.4+ (12.8+ for Blackwell); nvcc 13 builds
# the pinned llama.cpp base fine (precedent: dev-ml/basalt).
DEPEND="dev-util/nvidia-cuda-toolkit"
RDEPEND="
	${DEPEND}
	!sci-ml/llama-cpp
"
BDEPEND="
	dev-build/cmake
	dev-build/ninja
	dev-vcs/git
"

PATCHES=()

src_prepare() {
	cmake_src_prepare
	# Same patches, order and whitespace modes as scripts/build_linux_cuda.sh:
	# v1.1 base, then the two v1.2 broadening/striking patches. git apply works
	# on this non-git tarball tree.
	local ch="${WORKDIR}/chonk.cpp-${PV}"
	git apply --whitespace=nowarn "${ch}/release_bundle/chonk-v1.1.patch" || die
	git apply --whitespace=error "${ch}/patches/chonk-v2-broadening.patch" || die
	git apply --whitespace=error "${ch}/patches/chonk-v2-sniper-strikes.patch" || die
}

src_configure() {
	local mycmakeargs=(
		-DLLAMA_CURL=OFF
		-DGGML_CUDA=ON
		-DGGML_VULKAN=OFF
		# The upstream release arch set (Turing through Blackwell); the
		# script's nvidia-smi auto-detect is not reproducible for a package.
		-DCMAKE_CUDA_ARCHITECTURES="75;86;89;120a-real"
		-DGGML_CUDA_FA_QUANTS=all
		# Link the final runpath in: without this cmake bakes the build
		# directory into DT_RUNPATH (scanelf: NULL DT_RUNPATH security).
		-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON
		"-DCMAKE_INSTALL_RPATH=/usr/$(get_libdir)"
	)
	cmake_src_configure
}

src_compile() {
	# Only what upstream's build script builds; the full 'all' target drags in
	# every llama.cpp example.
	cmake_build llama-server llama-cli llama-perplexity
}

src_install() {
	local bin="${BUILD_DIR}/bin"
	dobin "${bin}/llama-server" "${bin}/llama-cli" "${bin}/llama-perplexity"

	# The CUDA backend plugin (and any other shared libs) land in bin/; they
	# belong in the libdir, the loader finds them there.
	local f
	for f in "${bin}"/*.so*; do
		[[ -e ${f} ]] || continue
		dolib.so "${f}"
	done

	# System-wide launcher, defaulting to the installed binaries.
	local launcher="${WORKDIR}/chonk.cpp-${PV}/chonk_launch.py"
	cp "${launcher}" "${T}/chonk_launch.py" || die
	sed -i -e 's|default=Path("./build/bin")|default=Path("/usr/bin")|' "${T}/chonk_launch.py" || die
	dobin "${T}/chonk_launch.py"
	dosym chonk_launch.py /usr/bin/chonk

	dodoc "${WORKDIR}/chonk.cpp-${PV}/README.md"
	dodoc "${WORKDIR}/chonk.cpp-${PV}/docs/LINUX.md"
}
