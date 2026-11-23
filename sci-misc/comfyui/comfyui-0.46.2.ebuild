# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{13..15} )
inherit python-single-r1

MY_PN="ComfyUI"

DESCRIPTION="Modular diffusion model GUI, API and backend with a graph/nodes UI"
HOMEPAGE="
	https://github.com/Comfy-Org/ComfyUI
	https://www.comfy.org/
"
SRC_URI="https://github.com/Comfy-Org/ComfyUI/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="GPL-3 Apache-2.0 MIT BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# Upstream lists its dependencies in requirements.txt, not in pyproject.toml
# (which carries no [project.dependencies] at all), and pins the three asset
# packages exactly:
#	comfyui-frontend-package==1.59.6 comfyui-workflow-templates==0.11.114
#	comfyui-embedded-docs==0.5.17
# comfy-aimdo/comfy-kitchen/comfy-angle are Comfy-Org's own (VRAM manager,
# kernels and the ANGLE renderer); main.py imports comfy_aimdo at startup.
# kornia, spandrel, pydantic, pydantic-settings, PyOpenGL and comfy-angle are
# the group upstream labels "non essential" but its bundled nodes import them.
RDEPEND="
	${PYTHON_DEPS}
	>=sci-misc/comfyui-frontend-package-1.59.6[${PYTHON_SINGLE_USEDEP}]
	>=sci-misc/comfyui-workflow-templates-0.11.114[${PYTHON_SINGLE_USEDEP}]
	>=sci-misc/comfyui-embedded-docs-0.5.17[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/pytorch-2.0.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchvision[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchsde[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/einops-0.6.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-4.50.3[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/tokenizers-0.13.3[${PYTHON_SINGLE_USEDEP}]
	sci-ml/sentencepiece[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/safetensors-0.4.2[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/comfy-kitchen-0.2.41[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.25[${PYTHON_USEDEP}]
		>=dev-python/aiohttp-3.11.8[${PYTHON_USEDEP}]
		>=dev-python/yarl-1.18.0[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		>=dev-python/pillow-10.1.0[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/alembic[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-2.0.0[${PYTHON_USEDEP}]
		dev-python/filelock[${PYTHON_USEDEP}]
		>=dev-python/av-17.0.0[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		>=dev-python/simpleeval-1.0.0[${PYTHON_USEDEP}]
		dev-python/blake3[${PYTHON_USEDEP}]
		>=dev-python/comfy-aimdo-0.6.0[${PYTHON_USEDEP}]
		dev-python/comfy-angle[${PYTHON_USEDEP}]
		>=dev-python/kornia-0.7.1[${PYTHON_USEDEP}]
		dev-python/spandrel[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.0[${PYTHON_USEDEP}] <dev-python/pydantic-3[${PYTHON_USEDEP}]
		>=dev-python/pydantic-settings-2.0[${PYTHON_USEDEP}] <dev-python/pydantic-settings-3[${PYTHON_USEDEP}]
		>=dev-python/pyopengl-3.1.8[${PYTHON_USEDEP}]
	')
"

src_install() {
	local dir=/opt/comfyui

	dodir "${dir}"
	# The whole tree has to stay together: the application imports its modules
	# top-level (import nodes, import folder_paths, ...) and finds its assets
	# (blueprints/, default_workflow.json, alembic_db/) relative to the files, so
	# it is not packaged into site-packages.
	cp -a "${S}/." "${ED}${dir}/" || die

	# development-only parts of the tree
	rm -rf "${ED}${dir}"/tests "${ED}${dir}"/tests-unit "${ED}${dir}"/.ci \
		"${ED}${dir}"/.github "${ED}${dir}"/.gitattributes "${ED}${dir}"/.gitignore \
		"${ED}${dir}"/.coderabbit.yaml || die

	# <<- strips the leading tabs of the ebuild body, so the indentation of the
	# script itself is written with spaces.
	cat > "${T}/comfyui" <<-EOF || die
		#!/bin/sh
		# ComfyUI keeps everything it writes (models, custom_nodes, input,
		# output, temp, user and its sqlite database) under the "base
		# directory", which defaults to the directory holding the program --
		# here the read-only /opt/comfyui.  Use the per-user location unless the
		# caller says otherwise with --base-directory or COMFYUI_BASE_DIR.
		base="\${COMFYUI_BASE_DIR:-\${HOME}/.local/share/comfyui}"

		for arg in "\$@"; do
		    case \${arg} in
		        --base-directory|--base-directory=*)
		            exec ${EPYTHON} ${dir}/main.py "\$@" ;;
		    esac
		done

		mkdir -p "\${base}/custom_nodes" || exit 1
		# upstream ships one real custom node (websocket image saving) next to
		# the program; expose it in the per-user base directory.  -n keeps a
		# node the user installed under the same name in place.
		for node in ${dir}/custom_nodes/*; do
		    [ -e "\${node}" ] || continue
		    ln -sn "\${node}" "\${base}/custom_nodes/" 2>/dev/null
		done

		exec ${EPYTHON} ${dir}/main.py --base-directory "\${base}" "\$@"
	EOF
	dobin "${T}/comfyui"

	einstalldocs
	dodoc LICENSE extra_model_paths.yaml.example requirements.txt
}

pkg_postinst() {
	elog "ComfyUI keeps its models, custom nodes, inputs, outputs and database"
	elog "under ${HOME}/.local/share/comfyui (override with COMFYUI_BASE_DIR or"
	elog "--base-directory); models go in its models/ subdirectory, or point at"
	elog "shared ones with the extra_model_paths.yaml.example in the docs."
}
