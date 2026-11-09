# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="C/C++ WebRTC network library"
HOMEPAGE="https://libdatachannel.org/"
JSON_COMMIT="4f8fba14066156b73f1189a2b8bd568bde5284c5"
PLOG_COMMIT="d8461e9d473e59fbcc1f79eee021550dcf81e618"
USRSCTP_COMMIT="7c31bd35c79ba67084ce029511193a19ceb97447"

SRC_URI="
	https://github.com/paullouisageneau/libdatachannel/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/nlohmann/json/archive/${JSON_COMMIT}.tar.gz -> json-${JSON_COMMIT}.tar.gz
	https://github.com/SergiusTheBest/plog/archive/${PLOG_COMMIT}.tar.gz -> plog-${PLOG_COMMIT}.tar.gz
	https://github.com/sctplab/usrsctp/archive/${USRSCTP_COMMIT}.tar.gz -> usrsctp-${USRSCTP_COMMIT}.tar.gz
"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="gnutls"

DEPEND="
	dev-libs/libjuice
	net-libs/libsrtp
	gnutls? ( net-libs/gnutls )
	!gnutls? ( dev-libs/openssl )
"
RDEPEND="${DEPEND}"

src_prepare() {
	default
	rmdir deps/json && ln -sv "${WORKDIR}"/json-4f8fba14066156b73f1189a2b8bd568bde5284c5 deps/json
	rmdir deps/plog && ln -sv "${WORKDIR}"/plog-d8461e9d473e59fbcc1f79eee021550dcf81e618 deps/plog
	rmdir deps/usrsctp && ln -sv "${WORKDIR}"/usrsctp-7c31bd35c79ba67084ce029511193a19ceb97447 deps/usrsctp
	sed -e "/DESTINATION/{s# lib\$# $(get_libdir)#}" \
		-i CMakeLists.txt
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		# vendored plog still declares cmake_minimum_required(VERSION 2.x)
		-DCMAKE_POLICY_VERSION_MINIMUM=3.5
		-DUSE_GNUTLS=$(usex gnutls)
		-DUSE_SYSTEM_SRTP=ON
		-DUSE_SYSTEM_JUICE=ON
		-DNO_EXAMPLES=ON
		-DNO_TESTS=ON
	)
	cmake_src_configure
}
