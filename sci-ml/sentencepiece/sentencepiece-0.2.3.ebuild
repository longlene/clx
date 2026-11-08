# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_OPTIONAL=1
DISTUTILS_USE_PEP517=setuptools
DISTUTILS_EXT=1
PYTHON_COMPAT=( python3_{13..15} )
inherit cmake distutils-r1

DESCRIPTION="Text tokenizer for Neural Network-based text generation"
HOMEPAGE="https://github.com/google/sentencepiece"
SRC_URI="https://github.com/google/sentencepiece/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# Apache-2.0: sentencepiece itself and the bundled libsais.
# BSD-2: bundled third_party/darts_clone (darts-clone) and rapidhash.
LICENSE="Apache-2.0 BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="python"

RDEPEND="
	dev-cpp/abseil-cpp:=
	dev-libs/protobuf:=
	dev-util/google-perftools
	python? ( ${PYTHON_DEPS} )
"
# flatc compiles the SentencePiece Lite schema and libflatbuffers is linked
# into the objects, but --as-needed drops it from every installed artifact
DEPEND="
	dev-libs/flatbuffers:=
	${RDEPEND}
"
BDEPEND="
	python? (
		${PYTHON_DEPS}
		${DISTUTILS_DEPS}
		dev-python/pybind11[${PYTHON_USEDEP}]
	)
"
REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
"

PATCHES=(
	"${FILESDIR}"/0001-drop-absl-status-builder.patch
	"${FILESDIR}"/0002-lite-link-absl-check.patch
	"${FILESDIR}"/0003-system-flatbuffers.patch
	"${FILESDIR}"/python-system-libs.patch
)

# Upstream vendors third_party/darts_clone and third_party/libsais and
# compiles both into the library; the tarball ships their sources, so no
# extra dev-libs/darts dependency is needed.  Keeping the vendored darts
# clone on purpose: dev-libs/darts is frozen at 0.32h (2018) and predates
# DoubleArray::validate(), the bounds check upstream added so that a
# corrupt precompiled_charsmap cannot cause out-of-bounds reads.

wrap_python() {
	if use python; then
		local phase=$1
		pushd python >/dev/null || die
		distutils-r1_${phase} "$@"
		popd >/dev/null || die
	fi
}

pkg_setup() {
	python_setup
}

src_prepare() {
	cmake_src_prepare

	# abseil-cpp >= 20260107 dropped absl::StatusBuilder and the
	# ABSL_RETURN_IF_ERROR macro that sentencepiece's error paths use
	# throughout, so swap those includes for a local shim.
	cp "${FILESDIR}/absl_status_builder_compat.h" src/ || die
	sed -i \
		-e 's|#include "absl/status/status_macros.h"|#include "absl_status_builder_compat.h"|' \
		-e 's|#include "absl/status/status_builder.h"|#include "absl_status_builder_compat.h"|' \
		src/*.cc src/*.h || die

	wrap_python ${FUNCNAME}
}

src_configure() {
	local mycmakeargs=(
		-DSPM_ABSL_PROVIDER=package
		-DSPM_PROTOBUF_PROVIDER=package
		-DSPM_FLATC_EXECUTABLE="${EPREFIX}/usr/bin/flatc"
		# system abseil requires C++20; upstream's own default is 20 as well
		-DCMAKE_CXX_STANDARD=20
	)

	cmake_src_configure
	wrap_python ${FUNCNAME}
}

src_compile() {
	cmake_src_compile

	# python/setup.py hardcodes '../build' as the location of the cmake build
	# tree; without it the extension module silently re-builds everything
	# itself, downloading abseil and protobuf with FetchContent.
	ln -snf "${BUILD_DIR}" "${S}/build" || die

	wrap_python ${FUNCNAME}
}

src_install() {
	cmake_src_install
	# installed explicitly: the python phase re-runs einstalldocs from python/,
	# where the top-level doc/ directory does not exist
	dodoc README.md doc/*.md
	wrap_python ${FUNCNAME}
}
