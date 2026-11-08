# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="RE2 Python bindings"
HOMEPAGE="https://github.com/google/re2"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="dev-libs/re2:="

RDEPEND="
	dev-libs/re2:=

"

src_prepare() {
	# scikit-build-core is installed system-wide and registers a setuptools
	# "finalize_distribution_options" plugin.  Importing that plugin pulls in
	# pathspec, which imports re2 -- and while building this very package the
	# in-tree re2/__init__.py is on sys.path before the _re2 extension exists,
	# so the wheel build dies with "cannot import name '_re2'".  Shadow the
	# plugin with a no-op for the duration of the build.
	shadow="${T}/ep-shadow/scikit_build_core"
	mkdir -p "${shadow}/setuptools" || die
	: > "${shadow}/__init__.py" || die
	: > "${shadow}/setuptools/__init__.py" || die
	cat > "${shadow}/setuptools/build_cmake.py" <<EOF || die
def finalize_distribution_options(self):
	pass
EOF
	export PYTHONPATH="${T}/ep-shadow${PYTHONPATH:+:${PYTHONPATH}}"
	distutils-r1_src_prepare
}

RESTRICT="test"
