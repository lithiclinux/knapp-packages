. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" --libdir=lib -Ddefault_library=shared -Dzlib=enabled -Dlinux-rom-fallback=false -Dinstall-scanpci=false
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-zlib')
				set -- "$@" -Dzlib=disabled
				;;
			'linux-rom-fallback')
				set -- "$@" -Dlinux-rom-fallback=true
				;;
			'install-scanpci')
				set -- "$@" -Dinstall-scanpci=true
				;;
			'no-shared')
				set -- "$@" -Ddefault_library=static
				;;
			'static')
				if ! printf '%s\n' $KNAPP_BUILD_ATTRIBUTES | grep -qx 'no-shared'; then
					set -- "$@" -Ddefault_library=both
				fi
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
	mkdir build || exit 1
	cd build || exit 1
	CC="$CC" CFLAGS="$CFLAGS" meson setup "$@" || exit 1
	ninja "-j$JOBS" || exit 1
	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET" || exit 1
	cd build || exit 1
	if ! DESTDIR="$DESTDIR" ninja install; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi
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
