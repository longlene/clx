# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Checksum algorithms for Smithy tooling"
HOMEPAGE="https://github.com/smithy-lang/smithy-python"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# the package's custom PEP 517 backend imports hatchling.build to make the wheel
BDEPEND="
	${PYTHON_DEPS}
	dev-python/hatchling[${PYTHON_USEDEP}]
"

src_configure() {
	# The distribution also carries a pyo3 extension that the same backend
	# compiles when cargo is on PATH. Upstream guarantees identical checksums
	# either way and there is no maturin in the tree, so the pure-Python
	# implementation is selected deliberately; it only costs speed on CRC32C,
	# CRC64NVME and the XXHash algorithms.
	export SMITHY_PYTHON_NATIVE_BUILD=never
}
