# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="HTTP components for Smithy tooling"
HOMEPAGE="https://github.com/smithy-lang/smithy-python"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="aiohttp awscrt cbor eventstream json urllib3"

# upstream pins awscrt~=0.32.0 while the tree only carries 0.38.x; the ceiling is
# left off that one flag deliberately rather than making it unsatisfiable, the
# smithy-side bounds below follow upstream's compatible-release ranges
RDEPEND="
	${PYTHON_DEPS}
	>=dev-python/smithy-core-0.13.0[${PYTHON_USEDEP}]
	<dev-python/smithy-core-0.14[${PYTHON_USEDEP}]
	aiohttp? (
		>=dev-python/aiohttp-3.11.12[${PYTHON_USEDEP}]
		<dev-python/aiohttp-4[${PYTHON_USEDEP}]
		>=dev-python/yarl-1.17.0[${PYTHON_USEDEP}]
	)
	awscrt? ( >=dev-python/awscrt-0.32.0[${PYTHON_USEDEP}] )
	cbor? (
		>=dev-python/smithy-cbor-0.5.0[${PYTHON_USEDEP}]
		<dev-python/smithy-cbor-0.6[${PYTHON_USEDEP}]
	)
	eventstream? (
		>=dev-python/smithy-aws-event-stream-0.7.0[${PYTHON_USEDEP}]
		<dev-python/smithy-aws-event-stream-0.8[${PYTHON_USEDEP}]
	)
	json? (
		>=dev-python/smithy-json-0.7.0[${PYTHON_USEDEP}]
		<dev-python/smithy-json-0.8[${PYTHON_USEDEP}]
	)
	urllib3? (
		>=dev-python/urllib3-2.0[${PYTHON_USEDEP}]
		<dev-python/urllib3-3[${PYTHON_USEDEP}]
	)
"
