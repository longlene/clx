# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="An open-source AI agent that lives in your terminal"
HOMEPAGE="https://github.com/QwenLM/qwen-code"
MY_BASE_URI="https://github.com/QwenLM/qwen-code/releases/download/v${PV}"
SRC_URI="
	amd64? ( ${MY_BASE_URI}/qwen-code-linux-x64.tar.gz -> ${P}-linux-amd64.tar.gz )
	arm64? ( ${MY_BASE_URI}/qwen-code-linux-arm64.tar.gz -> ${P}-linux-arm64.tar.gz )
"
S="${WORKDIR}/qwen-code"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"
RESTRICT="strip"

QA_PREBUILT="
	opt/qwen-code/node/bin/node
	opt/qwen-code/lib/node_modules/@qwen-code/audio-capture/prebuilds/*
	opt/qwen-code/lib/node_modules/@lydell/node-pty-*/prebuilds/*/*.node
	opt/qwen-code/lib/node_modules/@teddyzhu/clipboard-*/clipboard.*.node
	opt/qwen-code/lib/vendor/ripgrep/*/rg*
	opt/qwen-code/lib/vendor/landlock-run/*/*
"

src_install() {
	dodir /opt/qwen-code
	cp -a . "${ED}/opt/qwen-code/" || die

	# The bundled bin/qwen uses dirname $0 to locate node, which breaks when
	# called via a symlink from /usr/bin. Exec it by absolute path instead so it
	# still resolves the tree (and stamps QWEN_CODE_LAUNCHER_PATH for subprocesses).
	printf '#!/usr/bin/env sh\nexec /opt/qwen-code/bin/qwen "$@"\n' \
		> "${T}/qwen" || die

	insinto /usr/bin
	doins "${T}/qwen"
	fperms +x /usr/bin/qwen

	insinto /etc/${PN}
	doins "${FILESDIR}"/settings.json
}
