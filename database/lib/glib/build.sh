. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir="$PREFIX/lib" --buildtype=release --wrap-mode=nodownload -Dselinux=disabled -Dlibmount=disabled -Dman-pages=disabled -Ddtrace=disabled -Dsystemtap=disabled -Dsysprof=disabled -Ddocumentation=false -Dnls=disabled -Dglib_debug=disabled -Dlibelf=disabled -Dmultiarch=false -Dintrospection=disabled -Dtests=false -Dinstalled_tests=false -Dxattr=true -Dbsymbolic_functions=true -Dglib_assert=true -Dglib_checks=true

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'selinux')
				set -- "$@" -Dselinux=enabled
				;;
			'libmount')
				set -- "$@" -Dlibmount=enabled
				;;
			'man-pages')
				set -- "$@" -Dman-pages=enabled
				;;
			'dtrace')
				set -- "$@" -Ddtrace=enabled
				;;
			'systemtap')
				set -- "$@" -Dsystemtap=enabled
				;;
			'sysprof')
				set -- "$@" -Dsysprof=enabled
				;;
			'documentation')
				set -- "$@" -Ddocumentation=true
				;;
			'nls')
				set -- "$@" -Dnls=enabled
				;;
			'glib-debug')
				set -- "$@" -Dglib_debug=enabled
				;;
			'libelf')
				set -- "$@" -Dlibelf=enabled
				;;
			'multiarch')
				set -- "$@" -Dmultiarch=true
				;;
			'introspection')
				set -- "$@" -Dintrospection=enabled
				;;
			'tests')
				set -- "$@" -Dtests=true
				;;
			'installed-tests')
				set -- "$@" -Dinstalled_tests=true
				;;
			'no-xattr')
				set -- "$@" -Dxattr=false
				;;
			'no-bsymbolic-functions')
				set -- "$@" -Dbsymbolic_functions=false
				;;
			'no-glib-assert')
				set -- "$@" -Dglib_assert=false
				;;
			'no-glib-checks')
				set -- "$@" -Dglib_checks=false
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
