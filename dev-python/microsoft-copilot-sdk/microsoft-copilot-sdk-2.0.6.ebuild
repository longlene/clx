# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
# Upstream supports 3.11 through 3.14; python3_11 is gone from the tree.
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Python SDK for integrating the GitHub Copilot Agent into apps and services"
HOMEPAGE="https://github.com/microsoft/copilot-sdk"
SRC_URI="https://github.com/microsoft/copilot-sdk/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
# microsoft/copilot-sdk is one repository for dotnet, go, java, nodejs, python and rust.
S="${WORKDIR}/copilot-sdk-${PV}/python"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="telemetry test"

# The SDK talks JSON-RPC to the Copilot CLI, which it downloads at run time; nothing
# here needs the CLI to install.
RDEPEND="
	>=dev-python/httpx-0.24.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.11[${PYTHON_USEDEP}]
	dev-python/python-dateutil[${PYTHON_USEDEP}]
	telemetry? ( >=dev-python/opentelemetry-api-1.45.2[${PYTHON_USEDEP}] )
"
BDEPEND="
	test? (
		dev-python/opentelemetry-api[${PYTHON_USEDEP}]
		dev-python/opentelemetry-sdk[${PYTHON_USEDEP}]
		dev-python/pytest-asyncio[${PYTHON_USEDEP}]
		dev-python/pytest-timeout[${PYTHON_USEDEP}]
		dev-python/websockets[${PYTHON_USEDEP}]
	)
"

# pyproject sets asyncio_mode=auto and timeout=, so both plugins have to be loaded.
EPYTEST_PLUGINS=( pytest-asyncio pytest-timeout )
distutils_enable_tests pytest

# Nine modules import e2e.testharness, which builds the real Copilot CLI from the
# checkout while pytest collects them; test_stdio_shutdown and test_mcp_prompts_generated
# read fixtures from the monorepo's node test/harness, which release tarballs lack.
EPYTEST_IGNORE=(
	e2e
	test_client.py
	test_commands_and_elicitation.py
	test_e2e_context_lifecycle.py
	test_e2e_harness_cli_path.py
	test_mcp_prompts_generated.py
	test_replay_proxy.py
	test_session_e2e_cleanup.py
	test_shell_authentication.py
	test_stdio_shutdown.py
	test_timeout_cleanup.py
	test_timeout_diagnostics.py
)

EPYTEST_DESELECT=(
	# model_json_schema() reports the field names, not the Field aliases, with the
	# pydantic in the tree; upstream has no upper bound on pydantic.
	test_structured_output.py::test_typed_output_validates_schema_aliases_including_nested_models
)

src_prepare() {
	# pyproject keeps a development placeholder and CI injects the real version when
	# publishing, so a source build would install itself as 0.0.0.dev0.
	sed -i "s/^version = \"0\.0\.0\.dev0\"$/version = \"${PV}\"/" pyproject.toml || die
	distutils-r1_src_prepare
}
