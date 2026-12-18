# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Core Smithy components for AWS services and protocols"
HOMEPAGE="https://github.com/smithy-lang/smithy-python"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="checksums eventstream json xml"

RDEPEND="
	${PYTHON_DEPS}
	>=dev-python/smithy-core-0.13.0[${PYTHON_USEDEP}]
	<dev-python/smithy-core-0.14[${PYTHON_USEDEP}]
	checksums? (
		>=dev-python/smithy-aws-checksums-0.1.1[${PYTHON_USEDEP}]
		<dev-python/smithy-aws-checksums-0.2[${PYTHON_USEDEP}]
	)
	eventstream? (
		>=dev-python/smithy-aws-event-stream-0.7.0[${PYTHON_USEDEP}]
		<dev-python/smithy-aws-event-stream-0.8[${PYTHON_USEDEP}]
	)
	json? (
		>=dev-python/smithy-json-0.7.0[${PYTHON_USEDEP}]
		<dev-python/smithy-json-0.8[${PYTHON_USEDEP}]
	)
	xml? (
		>=dev-python/smithy-xml-0.6.0[${PYTHON_USEDEP}]
		<dev-python/smithy-xml-0.7[${PYTHON_USEDEP}]
	)
	>=dev-python/smithy-http-0.10.0[${PYTHON_USEDEP}]
	<dev-python/smithy-http-0.11[${PYTHON_USEDEP}]
	>=dev-python/aws-sdk-signers-0.6.0[${PYTHON_USEDEP}]
	<dev-python/aws-sdk-signers-0.7[${PYTHON_USEDEP}]
"
