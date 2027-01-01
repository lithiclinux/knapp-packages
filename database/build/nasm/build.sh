. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-gdb --disable-debug --disable-profiling --disable-largefile --disable-panic-abort --disable-pdf-compression --enable-gc --disable-lto --disable-sanitizer --disable-pedantic --disable-werror --disable-suggestions --disable-year2038

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'gdb')
				set -- "$@" --enable-gdb
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'profiling')
				set -- "$@" --enable-profiling
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'panic-abort')
				set -- "$@" --enable-panic-abort
				;;
			'pdf-compression')
				set -- "$@" --enable-pdf-compression
				;;
			'no-gc')
				set -- "$@" --disable-gc
				;;
			'lto')
				set -- "$@" --enable-lto
				;;
			'sanitizer')
				set -- "$@" --enable-sanitizer
				;;
			'pedantic')
				set -- "$@" --enable-pedantic
				;;
			'werror')
				set -- "$@" --enable-werror
				;;
			'suggestions')
				set -- "$@" --enable-suggestions
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'manpages')
				;;
			'docs')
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

# Overwriting the lib.sh install_package

install_package()
{
	: "${DESTDIR:?install_package: DESTDIR not set}"

	if ! run_install; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi

	if ! grep -qw manpages "$BUILD_LOGS/build_attributes"; then
		rm -rf "$DESTDIR$PREFIX/share/man"
	fi

	if ! grep -qw docs "$BUILD_LOGS/build_attributes"; then
		rm -rf "$DESTDIR$PREFIX/share/doc" "$DESTDIR$PREFIX/share/info"
	fi

	strip_package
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
