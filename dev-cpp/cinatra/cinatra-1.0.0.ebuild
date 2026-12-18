# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="modern c++, cross-platform, header-only, easy to use http framework"
HOMEPAGE="https://github.com/qicosmos/cinatra"
SRC_URI="https://github.com/qicosmos/cinatra/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="MIT Apache-2.0 Boost-1.0 BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"
IUSE="brotli ssl zlib"

# Header-only: the dependencies below are what consumers of the installed
# headers need. asio ships vendored in the tarball at 1.36.0 and is not
# installed; asio 1.38.0 and newer break cinatra's asio::post() calls with an
# ambiguous overload (verified against ::gentoo's 1.38.0/1.38.2), hence the
# ceiling. async_simple is also vendored upstream but ::gentoo/clx provides
# dev-cpp/async_simple, which compiles unmodified against these headers.
#
# The USE flags mirror upstream's opt-in macros -- they do not change the
# installed files, they pull in what a consumer needs to enable
# CINATRA_ENABLE_BROTLI / CINATRA_ENABLE_SSL / CINATRA_ENABLE_GZIP.
#
# iguana is reached only through cinatra/ylt/metric/* with
# CINATRA_ENABLE_METRIC_JSON defined, but it is header-only and the upstream
# tarball carries it as an (empty here) submodule, so depend on it rather than
# inventing a USE flag for it.
DEPEND="
	>=dev-cpp/asio-1.36.0 <dev-cpp/asio-1.38.0
	>=dev-cpp/async_simple-1.4
	>=dev-cpp/iguana-1.2.0
	brotli? ( app-arch/brotli:= )
	ssl? ( dev-libs/openssl:= )
	zlib? ( virtual/zlib:= )
"
RDEPEND="${DEPEND}"

src_install() {
	insinto /usr/include
	doins -r include/cinatra{,.hpp}
	einstalldocs
}
