. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --enable-shared --disable-static --disable-year2038 --disable-freetype-config --with-zlib --without-bzip2 --without-brotli --without-png --without-harfbuzz --without-librsvg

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
			'no-pic')
				set -- "$@" --disable-pic
				;;
			'no-largefile')
				set -- "$@" --disable-largefile
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'no-mmap')
				set -- "$@" --disable-mmap
				;;
			'freetype-config')
				set -- "$@" --enable-freetype-config
				;;
			'no-zlib')
				set -- "$@" --without-zlib
				;;
			'bzip2')
				set -- "$@" --with-bzip2
				;;
			'brotli')
				set -- "$@" --with-brotli
				;;
			'png')
				set -- "$@" --with-png
				;;
			'harfbuzz')
				set -- "$@" --with-harfbuzz
				;;
			'librsvg')
				set -- "$@" --with-librsvg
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
