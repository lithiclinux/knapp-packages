. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- -DCMAKE_C_COMPILER="$CC" -DCMAKE_C_FLAGS="$CFLAGS" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$PREFIX" -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_INSTALL_SYSCONFDIR=/etc -DBUILD_WSI_WAYLAND_SUPPORT=ON -DBUILD_WSI_XCB_SUPPORT=ON -DBUILD_WSI_XLIB_SUPPORT=OFF -DBUILD_WSI_XLIB_XRANDR_SUPPORT=OFF -DBUILD_TESTS=OFF -DBUILD_WERROR=OFF

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-wayland')
				set -- "$@" -DBUILD_WSI_WAYLAND_SUPPORT=OFF
				;;
			'no-xcb')
				set -- "$@" -DBUILD_WSI_XCB_SUPPORT=OFF
				;;
			'xlib')
				set -- "$@" -DBUILD_WSI_XLIB_SUPPORT=ON
				;;
			'xrandr')
				set -- "$@" -DBUILD_WSI_XLIB_XRANDR_SUPPORT=ON
				;;
			'tests')
				set -- "$@" -DBUILD_TESTS=ON
				;;
			'werror')
				set -- "$@" -DBUILD_WERROR=ON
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
	cmake -S . -B build -G Ninja "$@" || exit 1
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
