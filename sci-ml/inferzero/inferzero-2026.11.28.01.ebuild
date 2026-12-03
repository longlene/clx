# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="GGUF inference engine for Intel Arc GPUs, on Level Zero and OpenCL"
HOMEPAGE="
	https://github.com/rizagp/inferzero
	https://rizagp.github.io/inferzero/
"
SRC_URI="https://github.com/rizagp/inferzero/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0 MIT"
SLOT="0"
# x86-64 only: build.sh passes -mavx2 -mfma -mf16c and the kernels use Intel's
# sub-group and DPAS instructions.
KEYWORDS="~amd64"

# minja (the chat-template renderer, third_party/minja) has no Gentoo package and
# stays vendored; its own JSON dependency comes from the tree.
DEPEND="dev-cpp/nlohmann_json"
RDEPEND="
	dev-libs/level-zero:=
	net-misc/curl
	virtual/opencl
"

src_prepare() {
	default

	# -I third_party would otherwise pick up the vendored copy (3.11.3); minja
	# only needs a nlohmann::ordered_json, which the system one provides.
	rm -rf third_party/nlohmann || die
}

src_compile() {
	# build.sh is the whole Linux build: g++ -std=c++20 with its own -O2 and the
	# CPU flags above, the programs' sources in one translation unit each. The
	# OpenCL kernels are compiled by Intel's driver at run time, so nothing here
	# needs a GPU or the Level Zero / OpenCL headers. The list is build.sh's own
	# default (gguf_dump, the model header/tensor dumper, joined it on 2026-11-24)
	# plus xw_peak, which is missing there but is in upstream's release package.
	./build.sh runz serverz mgpu_probe ref_forward gpu_bench gguf_dump xw_peak || die
}

src_install() {
	local dest="opt/${PN}"

	# Upstream ships an unpack-anywhere tree, and the programs need it: they read
	# their OpenCL kernels ("zero/kernels/gemm.cl"), the web UI and the tables in
	# scripts/ relative to the working directory, so only the built binaries alone
	# would be useless. Their launcher starts them from the tree's root.
	dodir "/${dest}"
	cp -a . "${ED}/${dest}" || die

	# the same files upstream keeps out of its Linux package: the developers'
	# Python scripts, the notes but the three the programs and benchmarks read,
	# and the PDF fixtures only tests/test_doc_read.cpp looks for.
	find "${ED}/${dest}" -name '*.py' -delete || die
	find "${ED}/${dest}" -maxdepth 1 -name '*.md' \
		! -name 'README.md' ! -name 'USAGE.md' ! -name 'CHANGELOG.md' -delete || die
	rm -f "${ED}/${dest}"/tests/data/*.pdf || die
	rm -rf "${ED}/${dest}/.github" || die

	fperms 0755 "/${dest}/build.sh" "/${dest}/zero-launcher.sh" \
		"/${dest}/scripts/make-package-linux.sh"

	# The launcher resolves its own folder to find bin/ and the kernels, so a
	# symlink to it from /usr/bin would point it at /usr/bin; this wrapper gives
	# it the folder it expects. The programs it starts are in /opt/inferzero/bin.
	newbin - "${PN}" <<- EOF || die
		#!/bin/sh
		cd "/${dest}" || exit 1
		exec ./zero-launcher.sh "\$@"
	EOF
}
