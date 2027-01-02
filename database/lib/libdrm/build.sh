. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir=lib --buildtype=plain --wrap-mode=nodownload -Dintel=enabled -Dradeon=enabled -Damdgpu=enabled -Dnouveau=enabled -Dvmwgfx=disabled -Domap=disabled -Dexynos=disabled -Dfreedreno=disabled -Dtegra=disabled -Dvc4=disabled -Detnaviv=disabled -Dcairo-tests=disabled -Dman-pages=disabled -Dvalgrind=disabled -Dudev=true -Dfreedreno-kgsl=false -Dinstall-test-programs=false -Dtests=false

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-intel')
				set -- "$@" -Dintel=disabled
				;;
			'no-radeon')
				set -- "$@" -Dradeon=disabled
				;;
			'no-amdgpu')
				set -- "$@" -Damdgpu=disabled
				;;
			'no-nouveau')
				set -- "$@" -Dnouveau=disabled
				;;
			'vmwgfx')
				set -- "$@" -Dvmwgfx=enabled
				;;
			'omap')
				set -- "$@" -Domap=enabled
				;;
			'exynos')
				set -- "$@" -Dexynos=enabled
				;;
			'freedreno')
				set -- "$@" -Dfreedreno=enabled
				;;
			'tegra')
				set -- "$@" -Dtegra=enabled
				;;
			'vc4')
				set -- "$@" -Dvc4=enabled
				;;
			'etnaviv')
				set -- "$@" -Detnaviv=enabled
				;;
			'cairo-tests')
				set -- "$@" -Dcairo-tests=enabled
				;;
			'man-pages')
				set -- "$@" -Dman-pages=enabled
				;;
			'valgrind')
				set -- "$@" -Dvalgrind=enabled
				;;
			'no-udev')
				set -- "$@" -Dudev=false
				;;
			'freedreno-kgsl')
				set -- "$@" -Dfreedreno-kgsl=true
				;;
			'install-test-programs')
				set -- "$@" -Dinstall-test-programs=true
				;;
			'tests')
				set -- "$@" -Dtests=true
				;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done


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
