# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="22b1189ab293a490bad025bbcba8b2295a91012a"

inherit cmake

DESCRIPTION="Sparse and dense inference engine for the Qwen4 family on one Ada GPU"
HOMEPAGE="https://github.com/T-Crypt/halocline"
SRC_URI="https://github.com/T-Crypt/halocline/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/halocline-${COMMIT}"

# MIT: halocline itself and what it is derived from (Strata, Project Maya, Adamant,
# ggml/llama.cpp, llama.cpp's gguf-py, stb_image, DeepSeek's chat encoding).
# Apache-2.0: the Infernix and NInfer code it borrows. FFmpeg is dlopen'd at run
# time for video input and is not linked in.
LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64"

# No release tarballs and no version tags upstream: the snapshot is the date of
# COMMIT. Two things make a tagged release impossible to track here: CMake wants
# CUDA 13.0 or newer and refuses every architecture but sm_89 (RTX 4090 / Ada),
# and the ctest suites are a GPU suite (parity oracles against CPU references)
# plus a Python server suite that needs the interpreter to see this tree.
# The Python packages below are what the server (halocline serve execs
# python3 -m serve.server) and the pack converter import; they pull an
# interpreter in with them, so dev-lang/python is not spelled out here.
RDEPEND="
	>=dev-util/nvidia-cuda-toolkit-13.0
	media-video/ffmpeg
	dev-python/jinja2
	dev-python/numpy
	dev-python/pillow
	dev-python/psutil
	dev-python/pypdf
	dev-python/pyyaml
	dev-python/regex
	dev-python/tqdm
"
DEPEND="${RDEPEND}"
BDEPEND="
	>=dev-build/cmake-3.24
	dev-build/ninja
"

# The engine looks for serve/, data/ and its sibling programs two directories
# above its own binary (halo::platform::install_root()), so the whole tree has to
# move as one unit: /usr/share/halocline/{bin,serve,data,tools,examples}.
HALO_ROOT="/usr/share/${PN}"

src_configure() {
	local mycmakeargs=(
		# OFF by default too: the CPU/GPU parity programs and the bench fixtures.
		-DBUILD_TESTING=OFF
		-WERROR=OFF
	)
	cmake_src_configure
}

#: the executables the build ships into <source>/bin (cmake/platform.cmake).
# bin/halo is upstream's legacy symlink to the engine, not a second binary:
# copying it would put another 110 MB in the package.
HALO_SHIPPED=(halocline halocline-bench halocline-probe halocline-vision)

src_install() {
	exeinto "${HALO_ROOT}"/bin
	doexe "${HALO_SHIPPED[@]/#/${S}/bin/}"
	dosym halocline "${HALO_ROOT}"/bin/halo

	insinto "${HALO_ROOT}"
	doins -r serve tools data examples
	doins halo_config.json

	local exe
	for exe in "${HALO_SHIPPED[@]}"; do
		dosym "${HALO_ROOT}"/bin/${exe} "/usr/bin/${exe}"
	done

	dodoc README.md THIRD_PARTY_LICENSES
	dodoc -r docs
}
