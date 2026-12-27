# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit cmake python-single-r1

DESCRIPTION="Local inference engine for large language models on NVIDIA Blackwell GPUs"
HOMEPAGE="
	https://basaltllm.com
	https://github.com/jesdga95/basalt
"
SRC_URI="https://github.com/jesdga95/basalt/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

BDEPEND="
	>=dev-build/cmake-3.30
	dev-build/ninja
	>=sys-devel/gcc-13
"

# the engine builds with nvcc 13+ and loads cuBLAS 13 at runtime; the server is
# a Python program the engine runs with python3 from the install tree.
DEPEND="
	>=dev-util/nvidia-cuda-toolkit-13.0
"
RDEPEND="
	${DEPEND}
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/jinja2[${PYTHON_USEDEP}]
		dev-python/markupsafe[${PYTHON_USEDEP}]
		dev-python/regex[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/pypdf[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
	')
"

# the basalt binary finds its tree as the parent of the bin/ directory it runs
# from, so the tree lives here and /usr/bin holds symlinks into it
BASALT_HOME=/usr/lib/basalt

src_configure() {
	local mycmakeargs=(
		# the ebuild provides the Python environment; never let cmake run uv
		-DBASALT_PYTHON_ENV=OFF
		-DBUILD_TESTING=OFF
		-DBASALT_BUILD_BENCH=ON
	)
	cmake_src_configure
}

src_install() {
	insinto "${BASALT_HOME}"
	doins pyproject.toml uv.lock
	doins -r serve tools data

	# cmake/ship_to_bin drops the shipped programs in <source>/bin
	local bin
	local -a bins=( basalt basalt-bench basalt-device basalt-vision )
	for bin in "${bins[@]}"; do
		[[ -x ${S}/bin/${bin} ]] || die "bin/${bin} was not built"
		exeinto "${BASALT_HOME}/bin"
		doexe "${S}/bin/${bin}"
		dosym "${BASALT_HOME}/bin/${bin}" "/usr/bin/${bin}"
	done

	dodoc README.md LICENSE THIRD_PARTY_LICENSES
}
