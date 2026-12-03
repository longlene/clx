# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	autocfg@1.5.1
	bitflags@2.13.2
	block-buffer@0.10.4
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	core_detect@1.0.0
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crossterm@0.29.0
	crossterm_winapi@0.9.1
	crypto-common@0.1.7
	digest@0.10.7
	document-features@0.2.12
	errno@0.3.15
	fastrand@2.5.0
	generic-array@0.14.7
	getrandom@0.4.3
	itoa@1.0.19
	libc@0.2.191
	linux-raw-sys@0.12.1
	litrs@1.0.1
	lock_api@0.4.14
	memchr@2.8.3
	memoffset@0.9.1
	nix@0.31.3
	num-traits@0.2.19
	once_cell@1.21.4
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	proc-macro2@1.0.107
	proptest@1.12.0
	quote@1.0.47
	r-efi@6.0.0
	rand@0.10.4
	rand_core@0.10.1
	rand_xorshift@0.5.0
	redox_syscall@0.5.18
	regex-syntax@0.8.11
	rustix@1.1.6
	scopeguard@1.2.0
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	sha2@0.10.9
	smallvec@1.16.5
	syn@3.0.10
	tempfile@3.27.0
	typenum@1.20.1
	unarray@0.1.4
	unicode-ident@1.0.27
	version_check@0.9.5
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-link@0.2.1
	windows-sys@0.61.2
	zmij@1.0.23
"

inherit cargo

DESCRIPTION="Cross-platform micro-VM sandbox for agentic workloads"
HOMEPAGE="https://github.com/microsoft/nvx"

# NVX has no stable releases: upstream cuts a v0.1.0-dev.<hash> tag and a
# prerelease per merge to its dev branch, which is not a valid Portage version,
# so snapshots are named by date and pinned to the tagged commit.
COMMIT="f0adde9401230fbc073e23c1eaac21b4744ee833"
SRC_URI="
	https://github.com/microsoft/nvx/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/nvx-${COMMIT}/nvx"
DOCS_DIR="${WORKDIR}/nvx-${COMMIT}/doc"

LICENSE="MIT Apache-2.0 Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

# 'nvx download' fetches the OpenVMM binary, the kernel and the guest userlands
# from microsoft/nvx's GitHub releases with the host's curl, tar and git.
RDEPEND="
	app-arch/tar
	dev-vcs/git
	net-misc/curl
"
DEPEND="${RDEPEND}"

# Upstream pins 1.97.1 in rust-toolchain.toml; the crate itself needs only 1.89
# (edition 2024). The pin matters for the guest binaries and for OpenVMM, which
# are not built here.
BDEPEND=">=dev-lang/rust-1.97.1"

pkg_setup() {
	rust_pkg_setup
}

src_configure() {
	local myfeatures=( cli )
	use test && myfeatures+=( testing )

	# The eclass picks the features up from the myfeatures array; passing them
	# as arguments as well would duplicate them on the cargo command line.
	cargo_src_configure
}

src_test() {
	# Only the library's unit tests and the CLI suite, which drives the packaged
	# fake OpenVMM: vm_lifecycle needs a hypervisor, openvmm_* the OpenVMM
	# submodule, and guest_tools musl guest binaries.
	#
	# The filesystem suites bind their scratch directory into the guest at the
	# same path, which NVX roots refuse below /var, so they cannot run under
	# Portage's TMPDIR (/var/tmp/...).
	#
	# Kept short on purpose: one CLI test runs a VM whose control socket path must
	# stay under the 108-byte Unix socket limit.
	local scratch="/tmp/${PN}-tests"
	mkdir -p "${scratch}" || die
	addwrite "${scratch}"
	local -x TMPDIR="${scratch}"

	# The restore suite's namespace helper needs to write /proc/self/uid_map, and
	# the sandbox holds it read-only for both of the routes it tries.
	local CARGO_SKIP_TESTS=(
		host::restore::tests::a_queued_peer_cannot_be_the_vm_that_reuses_its_pid
	)

	cargo_src_test --lib --test cli

	rm -rf "${scratch}" || die
}

src_install() {
	# Only the CLI: with USE=test the testing feature also builds nvx's own fake
	# OpenVMM, which is a harness for its test suite, not a program to install.
	cargo_src_install --bin nvx

	dodoc README.md
	dodoc "${DOCS_DIR}"/{setup,run,usage,library}.md
	einstalldocs
}
