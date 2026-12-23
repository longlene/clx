# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python SDK for OpenShell sandbox management and command execution"
HOMEPAGE="
	https://github.com/ai-openshell/sdk-python
	https://docs.nvidia.com/openshell/latest/sdk/python
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/cloudpickle-3.0[${PYTHON_USEDEP}]
	>=dev-python/googleapis-common-protos-1.63[${PYTHON_USEDEP}]
	>=dev-python/grpcio-1.78.2[${PYTHON_USEDEP}]
	>=dev-python/httpx-0.27[${PYTHON_USEDEP}]
	>=dev-python/protobuf-6.31.1[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
	test? ( dev-python/pytest-asyncio[${PYTHON_USEDEP}] )
"

distutils_enable_tests pytest

python_test() {
	# Declared function-local: this portage build drops global EPYTEST_*
	# arrays from the phase environment (export whitelist), so the
	# assignments would silently vanish at the top level.
	# asyncio plugin required (asyncio_mode=auto); the proto regeneration
	# tests need the monorepo's proto/ which the sdist lacks, and the
	# typing test needs astral-sh/ty which is not packaged.
	local EPYTEST_PLUGINS=(pytest-asyncio)
	local EPYTEST_DESELECT=(
		tests/generate_python_proto_test.py::test_generate_package_relative_bindings[False]
		tests/generate_python_proto_test.py::test_generate_package_relative_bindings[True]
		tests/grpc_typing_test.py::test_generated_rpc_types[sync]
		tests/grpc_typing_test.py::test_generated_rpc_types[async]
	)
	# src layout; upstream CI runs pytest against an installed tree, the
	# tests themselves set no path (pyproject has no pythonpath)
	PYTHONPATH="${S}/src" epytest
}

src_prepare() {
	export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
	distutils-r1_src_prepare
}
