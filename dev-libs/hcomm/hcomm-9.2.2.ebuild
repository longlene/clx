# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_P="${PN}-${PV}"

DESCRIPTION="HCCP transport headers from the CANN hcomm communication library"
HOMEPAGE="https://github.com/hicann/hcomm"
SRC_URI="https://github.com/hicann/hcomm/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="CANN-Open-Software-License-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# hccp_ctx.h and friends include <infiniband/verbs.h>; nothing is compiled
# here, so rdma-core is only needed by whoever consumes these headers.
RDEPEND="sys-cluster/rdma-core"

src_install() {
	# Only the published network headers are installable: the rest of src/
	# needs the CANN build tree, and inc/private is used by hcomm itself.
	# Everything the public headers include sits next to them, so the tree is
	# installed flat.
	insinto /usr/include/hccp
	doins src/base_comm/resources/hccp/inc/network/*.h

	einstalldocs
	dodoc LICENSE
}
