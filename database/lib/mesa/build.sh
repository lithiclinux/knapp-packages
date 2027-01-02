. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir=lib --buildtype=plain --wrap-mode=nodownload -Degl=enabled -Dgbm=enabled -Dgles2=enabled -Dllvm=enabled -Dshared-llvm=enabled -Dzlib=enabled -Dzstd=enabled -Ddisplay-info=enabled -Dgles1=disabled -Dglvnd=disabled -Dvalgrind=disabled -Dlibunwind=disabled -Dlmsensors=disabled -Dhtml-docs=disabled -Dopengl=true -Dbuild-tests=false
	x11='x11'
	wayland='wayland'
	glx='dri'
	expat='enabled'
	g_iris='iris'
	g_crocus='crocus'
	g_i915='i915'
	g_radeonsi='radeonsi'
	g_r600='r600'
	g_r300='r300'
	g_nouveau='nouveau'
	g_virgl='virgl'
	g_svga='svga'
	g_llvmpipe='llvmpipe'
	g_softpipe=''
	g_zink=''
	g_d3d12=''
	g_asahi=''
	g_etnaviv=''
	g_ethosu=''
	g_freedreno=''
	g_lima=''
	g_panfrost=''
	g_rocket=''
	g_tegra=''
	g_v3d=''
	g_vc4=''
	v_intel='intel'
	v_intel_hasvk='intel_hasvk'
	v_amd='amd'
	v_swrast='swrast'
	v_nouveau=''
	v_virtio=''
	v_broadcom=''
	v_freedreno=''
	v_panfrost=''
	v_imagination=''
	v_asahi=''
	v_gfxstream=''

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-egl')
				set -- "$@" -Degl=disabled
				;;
			'no-gbm')
				set -- "$@" -Dgbm=disabled
				;;
			'no-gles2')
				set -- "$@" -Dgles2=disabled
				;;
			'no-llvm')
				set -- "$@" -Dllvm=disabled
				;;
			'no-shared-llvm')
				set -- "$@" -Dshared-llvm=disabled
				;;
			'no-zlib')
				set -- "$@" -Dzlib=disabled
				;;
			'no-zstd')
				set -- "$@" -Dzstd=disabled
				;;
			'no-display-info')
				set -- "$@" -Ddisplay-info=disabled
				;;
			'gles1')
				set -- "$@" -Dgles1=enabled
				;;
			'glvnd')
				set -- "$@" -Dglvnd=enabled
				;;
			'valgrind')
				set -- "$@" -Dvalgrind=enabled
				;;
			'libunwind')
				set -- "$@" -Dlibunwind=enabled
				;;
			'lmsensors')
				set -- "$@" -Dlmsensors=enabled
				;;
			'html-docs')
				set -- "$@" -Dhtml-docs=enabled
				;;
			'no-opengl')
				set -- "$@" -Dopengl=false
				;;
			'build-tests')
				set -- "$@" -Dbuild-tests=true
				;;
			'no-x11')
				x11=''
				;;
			'no-wayland')
				wayland=''
				;;
			'no-glx')
				glx='disabled'
				;;
			'no-expat')
				expat='disabled'
				;;
			'no-gallium-iris')
				g_iris=''
				;;
			'no-gallium-crocus')
				g_crocus=''
				;;
			'no-gallium-i915')
				g_i915=''
				;;
			'no-gallium-radeonsi')
				g_radeonsi=''
				;;
			'no-gallium-r600')
				g_r600=''
				;;
			'no-gallium-r300')
				g_r300=''
				;;
			'no-gallium-nouveau')
				g_nouveau=''
				;;
			'no-gallium-virgl')
				g_virgl=''
				;;
			'no-gallium-svga')
				g_svga=''
				;;
			'no-gallium-llvmpipe')
				g_llvmpipe=''
				;;
			'gallium-softpipe')
				g_softpipe='softpipe'
				;;
			'gallium-zink')
				g_zink='zink'
				;;
			'gallium-d3d12')
				g_d3d12='d3d12'
				;;
			'gallium-asahi')
				g_asahi='asahi'
				;;
			'gallium-etnaviv')
				g_etnaviv='etnaviv'
				;;
			'gallium-ethosu')
				g_ethosu='ethosu'
				;;
			'gallium-freedreno')
				g_freedreno='freedreno'
				;;
			'gallium-lima')
				g_lima='lima'
				;;
			'gallium-panfrost')
				g_panfrost='panfrost'
				;;
			'gallium-rocket')
				g_rocket='rocket'
				;;
			'gallium-tegra')
				g_tegra='tegra'
				;;
			'gallium-v3d')
				g_v3d='v3d'
				;;
			'gallium-vc4')
				g_vc4='vc4'
				;;
			'no-vulkan-intel')
				v_intel=''
				;;
			'no-vulkan-intel_hasvk')
				v_intel_hasvk=''
				;;
			'no-vulkan-amd')
				v_amd=''
				;;
			'no-vulkan-swrast')
				v_swrast=''
				;;
			'vulkan-nouveau')
				v_nouveau='nouveau'
				;;
			'vulkan-virtio')
				v_virtio='virtio'
				;;
			'vulkan-broadcom')
				v_broadcom='broadcom'
				;;
			'vulkan-freedreno')
				v_freedreno='freedreno'
				;;
			'vulkan-panfrost')
				v_panfrost='panfrost'
				;;
			'vulkan-imagination')
				v_imagination='imagination'
				;;
			'vulkan-asahi')
				v_asahi='asahi'
				;;
			'vulkan-gfxstream')
				v_gfxstream='gfxstream'
				;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	if [ -z "$x11" ]; then
		glx='disabled'
	fi
	if [ "$expat" = 'disabled' ]; then
		set -- "$@" -Dxmlconfig=disabled
	fi

	join()
	{
		list=''
		for item in "$@"; do
			if [ -n "$item" ]; then
				list="${list:+$list,}$item"
			fi
		done
		printf '%s' "$list"
	}

	set -- "$@" -Dglx="$glx" -Dexpat="$expat" \
		-Dplatforms="$(join "$x11" "$wayland")" \
		-Dgallium-drivers="$(join "$g_iris" "$g_crocus" "$g_i915" "$g_radeonsi" "$g_r600" "$g_r300" "$g_nouveau" "$g_virgl" "$g_svga" "$g_llvmpipe" "$g_softpipe" "$g_zink" "$g_d3d12" "$g_asahi" "$g_etnaviv" "$g_ethosu" "$g_freedreno" "$g_lima" "$g_panfrost" "$g_rocket" "$g_tegra" "$g_v3d" "$g_vc4")" \
		-Dvulkan-drivers="$(join "$v_intel" "$v_intel_hasvk" "$v_amd" "$v_swrast" "$v_nouveau" "$v_virtio" "$v_broadcom" "$v_freedreno" "$v_panfrost" "$v_imagination" "$v_asahi" "$v_gfxstream")"

	cd "$TARGET" || exit 1
	CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" meson setup build "$@" || exit 1
	ninja -C build "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

case "$1" in
	'fetch_sources'|'prepare_build'|'build_package'|'install_package')
		"$1"
		;;
	*)
		printf 'build.sh: ERROR: unknown function\n'
		exit 1
		;;
esac
