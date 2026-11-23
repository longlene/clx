# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_COMMIT="6aee1683262f53890e7a182f59ffb29c3c78fb6b"

inherit common-lisp-3

DESCRIPTION="A flexible and extensible video game engine"
HOMEPAGE="
	https://shirakumo.org/docs/trial/
	https://codeberg.org/shirakumo/trial
"
SRC_URI="https://codeberg.org/shirakumo/trial/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}"/${PN}

LICENSE="ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

RDEPEND="${DEPEND}
	dev-lisp/trivial-features
	dev-lisp/3d-math
	dev-lisp/3d-spaces
	dev-lisp/alexandria
	dev-lisp/atomics
	dev-lisp/bordeaux-threads
	dev-lisp/cl-gamepad
	dev-lisp/cl-opengl
	dev-lisp/cl-ppcre
	dev-lisp/closer-mop
	dev-lisp/jzon
	dev-lisp/convex-covering
	dev-lisp/deploy
	dev-lisp/depot
	dev-lisp/documentation-utils
	dev-lisp/filesystem-utils
	dev-lisp/float-features
	dev-lisp/flow
	dev-lisp/for
	dev-lisp/form-fiddle
	dev-lisp/glsl-toolkit
	dev-lisp/ieee-floats
	dev-lisp/imagine
	dev-lisp/lambda-fiddle
	dev-lisp/language-codes
	dev-lisp/lquery
	dev-lisp/lru-cache
	dev-lisp/machine-state
	dev-lisp/manifolds
	dev-lisp/memory-regions
	dev-lisp/messagebox
	dev-lisp/native-repl
	dev-lisp/nibbles
	dev-lisp/open-with
	dev-lisp/pathname-utils
	dev-lisp/precise-time
	dev-lisp/promise
	dev-lisp/quickhull
	dev-lisp/random-sampling
	dev-lisp/random-state
	dev-lisp/random-noise
	dev-lisp/sha3
	dev-lisp/simple-tasks
	dev-lisp/system-locale
	dev-lisp/text-draw
	dev-lisp/trivial-deprecate
	dev-lisp/trivial-extensible-sequences
	dev-lisp/trivial-garbage
	dev-lisp/trivial-indent
	dev-lisp/verbose
	dev-lisp/zpng
"
