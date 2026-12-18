# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	aes@0.9.4
	anyhow@1.0.105
	async-trait@0.1.92
	autocfg@1.5.1
	bitflags@2.13.2
	bluer@0.17.4
	bumpalo@3.20.4
	bytes@1.12.2
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	cipher@0.5.2
	cpubits@0.1.1
	cpufeatures@0.3.2
	crypto-common@0.2.2
	custom_debug@0.6.2
	custom_debug_derive@0.6.2
	darling@0.20.11
	darling_core@0.20.11
	darling_macro@0.20.11
	dbus-crossroads@0.5.3
	dbus-tokio@0.7.6
	dbus@0.9.12
	displaydoc@0.2.7
	endi@1.1.1
	errno@0.3.15
	fastrand@2.5.0
	fnv@1.0.7
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	getrandom@0.4.4
	heck@0.5.0
	hex@0.4.3
	hybrid-array@0.4.16
	ident_case@1.0.1
	inout@0.2.6
	itoa@1.0.19
	js-sys@0.3.107
	lazy_static@1.5.1
	libc@0.2.191
	libdbus-sys@0.2.7
	linux-raw-sys@0.12.1
	log@0.4.35
	macaddr@1.0.1
	memchr@2.8.4
	memoffset@0.9.1
	mio@1.2.6
	nix@0.29.0
	num-derive@0.4.2
	num-traits@0.2.19
	once_cell@1.21.4
	ordered-stream@0.2.0
	pin-project-internal@1.2.0
	pin-project-lite@0.2.19
	pin-project@1.2.0
	pkg-config@0.3.34
	proc-macro2@1.0.107
	quote@1.0.47
	r-efi@7.2.0
	rustix@1.1.6
	rustversion@1.0.23
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_json@1.0.157
	serde_repr@0.1.21
	signal-hook-registry@1.4.9
	slab@0.4.12
	socket2@0.6.7
	strsim@0.11.1
	strum@0.26.3
	strum_macros@0.26.4
	syn@2.0.119
	syn@3.0.10
	synstructure@0.13.2
	tempfile@3.27.0
	tokio-macros@2.7.2
	tokio-stream@0.1.19
	tokio@1.54.2
	typenum@1.20.1
	uds_windows@1.2.1
	unicode-ident@1.0.27
	uuid@1.29.3
	wasi@0.11.1+wasi-snapshot-preview1
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	windows-link@0.2.1
	windows-sys@0.61.2
	winnow@1.0.5
	zbus@6.6.0
	zbus_macros@6.6.0
	zbus_utils@6.2.0
	zcheapstr@1.4.0
	zeroize@1.9.2
	zmij@1.0.23
	zruntime@0.2.5
"
RUST_MIN_VER="1.85"
inherit cargo systemd

MY_PV="${PV/_beta/-beta.}"
MY_P="PlasmaPods-${MY_PV}"
DESCRIPTION="AirPods battery, noise control and listening profiles for KDE Plasma 6"
HOMEPAGE="https://github.com/Lucenx9/PlasmaPods"
SRC_URI="https://github.com/Lucenx9/PlasmaPods/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/${MY_P}"

LICENSE="AGPL-3 BSD-2 MIT Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64"

# qtdeclarative/qtsvg/kirigami/plasma-workspace are needed by the plasmoid at
# runtime inside the Plasma shell; bluez and dbus by the daemon.
RDEPEND="
	|| (
		media-video/pipewire[sound-server(-)]
		media-sound/pulseaudio-daemon
	)
	dev-qt/qtdeclarative
	kde-frameworks/kirigami
	dev-qt/qtsvg
	kde-plasma/plasma-workspace
	net-wireless/bluez
	sys-apps/dbus
	sys-apps/systemd
	x11-libs/libnotify
"
DEPEND="
	sys-apps/dbus
"
BDEPEND="
	virtual/pkgconfig
"

QA_FLAGS_IGNORED="usr/bin/plasmapods usr/bin/plasmapods-cli"

pkg_setup() {
	rust_pkg_setup
}

src_test() {
	# upstream runs only the protocol test suite (others need hardware)
	cargo_src_test --test protocol || die
}

src_install() {
	cargo_src_install
	local id="io.github.Lucenx9.PlasmaPods"

	systemd_newuserunit packaging/plasmapods.service plasmapods.service
	sed -i 's|^ExecStart=%h/.local/bin/|ExecStart=/usr/bin/|' \
		"${ED}/usr/lib/systemd/user/plasmapods.service" || die

	insinto /usr/share/kglobalaccel
	newins "packaging/${id}.desktop" "${id}.desktop"

	insinto "/usr/share/plasma/plasmoids/${id}"
	doins -r plasmoid/.

	dodoc README.md NOTICE
}
