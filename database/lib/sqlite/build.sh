. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-shared --disable-static --disable-debug --disable-rpath --enable-threadsafe --enable-load-extension --enable-math --enable-json --enable-carray --enable-static-shell --enable-readline --disable-memsys3 --disable-memsys5 --disable-fts3 --disable-fts4 --disable-fts5 --disable-update-limit --disable-geopoly --disable-rbu --disable-rtree --disable-session --disable-dbpage --disable-dbstat --disable-column-metadata --disable-all --disable-editline --disable-icu-collations --disable-static-cli-shell --disable-scanstatus

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-shared')
				set -- "$@" --disable-shared
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'no-threadsafe')
				set -- "$@" --disable-threadsafe
				;;
			'no-load-extension')
				set -- "$@" --disable-load-extension
				;;
			'no-math')
				set -- "$@" --disable-math
				;;
			'no-json')
				set -- "$@" --disable-json
				;;
			'no-carray')
				set -- "$@" --disable-carray
				;;
			'no-static-shell')
				set -- "$@" --disable-static-shell
				;;
			'no-readline')
				set -- "$@" --disable-readline
				;;
			'memsys3')
				set -- "$@" --enable-memsys3
				;;
			'memsys5')
				set -- "$@" --enable-memsys5
				;;
			'fts3')
				set -- "$@" --enable-fts3
				;;
			'fts4')
				set -- "$@" --enable-fts4
				;;
			'fts5')
				set -- "$@" --enable-fts5
				;;
			'update-limit')
				set -- "$@" --enable-update-limit
				;;
			'geopoly')
				set -- "$@" --enable-geopoly
				;;
			'rbu')
				set -- "$@" --enable-rbu
				;;
			'rtree')
				set -- "$@" --enable-rtree
				;;
			'session')
				set -- "$@" --enable-session
				;;
			'dbpage')
				set -- "$@" --enable-dbpage
				;;
			'dbstat')
				set -- "$@" --enable-dbstat
				;;
			'column-metadata')
				set -- "$@" --enable-column-metadata
				;;
			'all')
				set -- "$@" --enable-all
				;;
			'editline')
				set -- "$@" --enable-editline
				;;
			'icu-collations')
				set -- "$@" --enable-icu-collations
				;;
			'static-cli-shell')
				set -- "$@" --enable-static-cli-shell
				;;
			'scanstatus')
				set -- "$@" --enable-scanstatus
				;;
			'icu')
				set -- "$@" --with-icu-config=auto
				;;
			'soname-legacy')
				set -- "$@" --soname=legacy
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
	./configure "$@" || exit 1
	make "-j$JOBS" || exit 1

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
