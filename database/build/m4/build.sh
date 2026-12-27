. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --without-dmalloc --without-libsigsegv --disable-assert --disable-rpath --disable-changeword --disable-nls --disable-year2038 --disable-c++ --disable-largefile --disable-silent-rules

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'dmalloc')
				set -- "$@" --with-dmalloc
				;;
			'libsigsegv')
				set -- "$@" --with-libsigsegv
				;;
			'assert')
				set -- "$@" --enable-assert
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'changeword')
				set -- "$@" --enable-changeword
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'c++')
				set -- "$@" --enable-c++
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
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
