# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Modern C++20 ORM supporting MySQL, PostgreSQL, SQLite and MariaDB"
HOMEPAGE="https://github.com/qicosmos/ormpp"
SRC_URI="https://github.com/qicosmos/ormpp/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="async mariadb mysql postgres sqlite"

# Header-only: the dependencies below are what consumers of the installed
# headers need.
#
# The tarball vendors iguana/ and frozen/ (an iguana 1.0.5-era snapshot), but
# ormpp compiles unmodified against the packaged dev-cpp/iguana -- which owns
# /usr/include/iguana and /usr/include/frozen -- so the vendored copies are not
# installed; installing them would collide with dev-cpp/iguana.
#
# async mirrors what ormpp/asio_async_simple_adapter.hpp,
# async_connection_pool.hpp and mysql_async*.hpp include (asio, async_simple,
# and cinatra's coro_io pool). asio is capped because cinatra, and ormpp's own
# asio::post() usage, do not build against asio 1.38 and newer. The per-backend
# headers are opt-in by the consumer including them, and <mysql.h> is only
# reached with ORMPP_ENABLE_MYSQL defined.
#
# Consumers must include <coroutine> before any ormpp header that pulls in
# query.hpp -- upstream headers do not include it themselves.
RDEPEND="
	>=dev-cpp/iguana-1.2.0
	async? (
		dev-cpp/async_simple
		dev-cpp/cinatra
		>=dev-cpp/asio-1.36.0 <dev-cpp/asio-1.38.0
		dev-libs/openssl:=
	)
	mariadb? ( dev-db/mariadb-connector-c )
	mysql? ( virtual/mysql )
	postgres? ( dev-db/postgresql:= )
	sqlite? ( dev-db/sqlite:3 )
"

src_install() {
	insinto /usr/include
	doins -r ormpp
	dodoc README.md
}
