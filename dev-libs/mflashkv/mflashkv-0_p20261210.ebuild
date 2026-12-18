# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="bb41d635687cb3e2e5ae3ab09d13bcba4e5e1ae8"

# Queue depth compiled into the library; callers must build against the same
# -DMFLASHKV_IO_DEPTH value (256, 512, 1024 or 2048).
MFLASHKV_IO_DEPTH=2048

DESCRIPTION="Accelerator-initiated 4 KiB NVMe block I/O for CUDA and Ascend kernels"
HOMEPAGE="https://github.com/MiniMax-AI/MFlashKV"
SRC_URI="https://github.com/MiniMax-AI/MFlashKV/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/MFlashKV-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# The ascend backend needs an AArch64 host with an Ascend 950 AIV and the CANN
# toolchain; the CUDA backend needs a Hopper or newer GPU.
IUSE="ascend +cuda doca examples"
REQUIRED_USE="
	doca? ( cuda )
"

# DOCA GPUNetIO supplies libdoca_verbs/libdoca_common and the mlx5 glue used
# for RoCEv2 links; the local transport needs neither. Upstream expects the
# SDK under /opt/mellanox/doca, which is where the vendor packages install it.
# On the Ascend side Bisheng and the ACL runtime come from the CANN toolkit,
# the symmetric-memory layer from ACLSHMEM, and the HCCP transport headers the
# UDMA queue code includes from hcomm.
RDEPEND="
	ascend? (
		>=dev-libs/ascend-cann-9.2
		>=dev-libs/accl-shmem-1.6
		>=dev-libs/hcomm-9.2
	)
	cuda? (
		>=dev-util/nvidia-cuda-toolkit-12.2
		doca? (
			>=net-libs/doca-3.4.0112
			sys-cluster/rdma-core
		)
	)
"
DEPEND="
	${RDEPEND}
"

inherit toolchain-funcs

# Locate the toolkit: this tree installs it under /opt/cuda, upstream uses
# /usr/local/cuda-${SLOT}.
mflashkv_cuda_root() {
	local dir
	for dir in "${CUDA_PATH:-}" /opt/cuda /usr/local/cuda /usr/local/cuda-*; do
		if [[ -x "${dir}/bin/nvcc" ]]; then
			printf '%s' "${dir}"
			return 0
		fi
	done
	die "No CUDA toolkit found; install dev-util/nvidia-cuda-toolkit"
}

src_prepare() {
	default

	# The SDK link directories must not be baked into the ELFs; the loader
	# finds them through the toolkit's env.d entry.
	if use cuda; then
		sed -i \
			-e 's@ -Wl,-rpath,\$(CUDA)/lib64@@' \
			-e 's@ -Wl,-rpath,\$(DOCA)/lib/x86_64-linux-gnu@@' \
			src/cuda/Makefile || die
	fi
}

src_compile() {
	tc-export CC CXX

	local cuda_root
	if use cuda; then
		cuda_root="$(mflashkv_cuda_root)"
		einfo "Building the CUDA backend against ${cuda_root}"

		# Hopper is the oldest GPU the transport supports; compute_90 PTX is
		# emitted as well so newer devices JIT instead of failing to load.
		local -a cudaargs=(
			"CUDA=${cuda_root}"
			"BUILD=${T}/cuda"
			"ARCH=sm_90"
			"DEPTH=${MFLASHKV_IO_DEPTH}"
		)
		use doca || cudaargs+=( LOCAL_ONLY=1 )
		emake -C src/cuda "${cudaargs[@]}"
	fi

	if use ascend; then
		# src/ascend/Makefile reads the CANN root from ASCEND_HOME_PATH and the
		# ACLSHMEM tree from SHMEM_SRC; portage strips both from the env. The
		# toolkit records its path in an env.d file the build environment does
		# not read, so ask portage which slot is installed.
		local cann pf
		pf=$(best_version dev-libs/ascend-cann)
		pf=${pf##*/}
		cann="/opt/Ascend/cann/${pf##*-cann-}"
		[[ -x "${cann}/bin/bisheng" ]] ||
			die "No Bisheng compiler under ${cann}; reinstall dev-libs/ascend-cann"
		# Bisheng looks its toolkit root up in the environment, and make does
		# not export command-line variables, so spell it both ways.
		export ASCEND_HOME_PATH="${cann}"

		emake -C src/ascend \
			"ASCEND_HOME_PATH=${cann}" \
			"SHMEM_SRC=${EPREFIX}/opt/Ascend/shmem" \
			"SHMEM_PREFIX=${EPREFIX}/opt/Ascend/shmem" \
			"HCCP_INCLUDE=${EPREFIX}/usr/include/hccp" \
			"BUILD=${T}/ascend"
	fi

	# Userspace helpers of the out-of-tree SSD target module, built standalone:
	# the module itself needs kernel sources and is not installed.
	${CC} ${CFLAGS} ${LDFLAGS} -std=gnu11 -Wall -Wextra -Iinclude \
		target/target_ctl.c -o "${T}"/mflashkv_target_ctl ||
		die "target_ctl build failed"

	if use cuda; then
		${CC} ${CFLAGS} ${LDFLAGS} -std=gnu11 -Wall -Wextra -Iinclude \
			-I"${cuda_root}/include" target/target_hbm.c \
			-o "${T}"/mflashkv_target_hbm \
			-L"${cuda_root}/lib64/stubs" -lcuda ||
			die "target_hbm build failed"
	fi
}

src_install() {
	insinto /usr/include
	doins -r include/mflashkv

	if use cuda; then
		local dir="${T}/cuda$(usex doca '' /cuda-local)"
		dolib.a "${dir}/libmflashkv_cuda.a"

		if use examples; then
			local x
			for x in read write; do
				newbin "${dir}/${x}" "mflashkv-${x}"
			done
		fi
	fi

	if use ascend; then
		dolib.so "${T}/ascend/libmflashkv_ascend.so"

		if use examples; then
			local x
			for x in read write; do
				newbin "${T}/ascend/${x}" "mflashkv-ascend-${x}"
			done
		fi
	fi

	dobin "${T}"/mflashkv_target_ctl
	use cuda && dobin "${T}"/mflashkv_target_hbm

	einstalldocs
	dodoc LICENSE API_IOLINK.md DESIGN.md docs/MFlashKV-MiniMax.pdf
	docinto target
	dodoc target/README.md
}
