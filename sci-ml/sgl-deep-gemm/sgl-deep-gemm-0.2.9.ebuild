# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..15} )

inherit python-single-r1

MY_PN="DeepGEMM"
MY_P="${MY_PN}-${PV}"

# The distribution is sgl-deep-gemm but the import name is deep_gemm, so that
# sglang's deep_gemm_wrapper can keep doing "import deep_gemm" (see
# sgl_deep_gemm/pyproject.toml).  ${PV} is sgl_deep_gemm/VERSION; the upstream
# DeepGEMM code inside the tree carries its own version (2.8.2 at this tag).
CUTLASS_COMMIT="2c85f497547eb441f0fe80bfb0fb2e6f9add1719"
DEEP_JIT_COMMIT="3732a3b9a0a2e5126396908a362ba5abdf043b2f"

DESCRIPTION="SGLang fork of DeepGEMM: FP8 GEMM kernels with fine-grained scaling"
HOMEPAGE="
	https://github.com/sgl-project/DeepGEMM
	https://pypi.org/project/sgl-deep-gemm/
"
SRC_URI="
	https://github.com/sgl-project/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/NVIDIA/cutlass/archive/${CUTLASS_COMMIT}.tar.gz -> cutlass-${CUTLASS_COMMIT}.tar.gz
	https://github.com/deepseek-ai/DeepJIT/archive/${DEEP_JIT_COMMIT}.tar.gz -> DeepJIT-${DEEP_JIT_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_P}"

# BSD for the vendored CUTLASS headers, MIT for the vendored deep_jit headers;
# both are installed into the package because the runtime JIT compiles against
# them.
LICENSE="Apache-2.0 BSD MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# dev-util/nvidia-cuda-toolkit is a runtime dependency: deep_jit compiles the
# kernels on first use, through nvrtc, against the CUTLASS/deep_jit headers that
# get installed into the package itself.
RDEPEND="
	${PYTHON_DEPS}
	>=sci-ml/pytorch-2.7.0[${PYTHON_SINGLE_USEDEP}]
	dev-util/nvidia-cuda-toolkit
	$(python_gen_cond_dep '
		dev-python/triton[${PYTHON_USEDEP}]
	')
"

DEPEND="
	${RDEPEND}
"

# tests/ drives the kernels on a GPU (and the dev extra pins tilelang, which has
# no ebuild).
RESTRICT="test"

src_unpack() {
	unpack ${A}

	# The GitHub archive leaves the two submodule directories empty.  The CUTLASS
	# pin is vendored rather than taken from dev-libs/cutlass: these kernels are
	# written against the exact CUTLASS revision the release was tested with.
	rm -rf "${S}/third-party/cutlass" "${S}/third-party/deep_jit" || die
	mv "${WORKDIR}/cutlass-${CUTLASS_COMMIT}" "${S}/third-party/cutlass" || die
	mv "${WORKDIR}/DeepJIT-${DEEP_JIT_COMMIT}" "${S}/third-party/deep_jit" || die
}

src_compile() {
	# Replicates upstream's build_sgl_deep_gemm.sh staging: the sgl-deep-gemm
	# distribution is a subset of the deep_gemm tree plus the fork's own
	# __init__, with the JIT headers bundled.
	local stagedir="${S}/build/deep_gemm"
	rm -rf "${S}/build" || die
	mkdir -p "${stagedir}/include" || die

	cp sgl_deep_gemm/LICENSE sgl_deep_gemm/README.md sgl_deep_gemm/pyproject.toml "${S}/build/" || die
	cp sgl_deep_gemm/__init__.py sgl_deep_gemm/cuda_helpers.py sgl_deep_gemm/build_ext.py "${stagedir}/" || die
	cp deep_gemm/epilogue.py deep_gemm/locality_domain.py "${stagedir}/" || die

	local sub
	for sub in utils testing legacy mega; do
		cp -r "deep_gemm/${sub}" "${stagedir}/" || die
	done

	cp -r deep_gemm/include/deep_gemm "${stagedir}/include/deep_gemm" || die
	cp -r third-party/cutlass/include/cute "${stagedir}/include/cute" || die
	cp -r third-party/cutlass/include/cutlass "${stagedir}/include/cutlass" || die
	cp -r third-party/deep_jit/include/deep_jit "${stagedir}/include/deep_jit" || die

	tr -d '[:space:]' < sgl_deep_gemm/VERSION > "${stagedir}/VERSION" || die

	# A TORCH_LIBRARY extension with no CPython dependency, so one _C.so serves
	# every PYTHON_COMPAT target.
	export CUDA_HOME="${EPREFIX}/opt/cuda"
	"${EPYTHON}" "${S}/sgl_deep_gemm/build_ext.py" "${S}" "${stagedir}/_C.so" || die
}

src_install() {
	# module contents -> ${PYTHON_SITEDIR}/deep_gemm (see sci-ml/cosyvoice for the
	# same idiom: python_moduleinto <pkg> + python_domodule <dir>/. )
	python_moduleinto deep_gemm
	python_domodule "${S}/build/deep_gemm/."

	dodoc README.md sgl_deep_gemm/README.md
}
