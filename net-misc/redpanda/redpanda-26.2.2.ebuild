# Copyright 2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Streaming data platform for developers, Kafka API compatible"
HOMEPAGE="https://redpanda.com/ https://github.com/redpanda-data/redpanda"
SRC_URI="https://github.com/redpanda-data/redpanda/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

# Code is under the Business Source License 1.1 (licenses/bsl.md) turning
# Apache-2.0 four years after each release, plus the Redpanda Community
# License (licenses/rcl.md) for some newer components. Neither is OSI.
LICENSE="BSL-1.1 Redpanda-Community-1.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# NOTE: upstream dropped the CMake build entirely in favor of Bazel 9
# (MODULE.bazel). A full build is not packageable like this yet: bazelisk
# downloads Bazel itself, MODULE.bazel pins a Debian-11 LLVM 22.1.0 toolchain
# with its own x86_64/aarch64 sysroots, and the dependency graph is resolved
# through BCR module extensions, a rules_rust crate hub, and a pip hub
# (~617 download URLs). The old CMake phases (up to 21.9.5) cannot run
# against this tree, so this ebuild only stages the sources and runtime
# data; no binaries are built. See licenses/third_party.md for what upstream
# bundles.

src_install() {
	insinto /usr/share/redpanda
	doins -r tools conf

	dodoc README.md

	docinto licenses
	dodoc licenses/*
}
