. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --enable-shared --disable-static --disable-silent-rules --disable-maintainer-mode --disable-assert --disable-cxx --disable-profiling --enable-fat --enable-assembly --enable-fft --disable-old-fft-full --disable-nails --with-pic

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
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'maintainer-mode')
				set -- "$@" --enable-maintainer-mode
				;;
			'assert')
				set -- "$@" --enable-assert
				;;
			'cxx')
				set -- "$@" --enable-cxx
				;;
			'profiling')
				set -- "$@" --enable-profiling
				;;
			'no-fat')
				set -- "$@" --disable-fat
				;;
			'no-assembly')
				set -- "$@" --disable-assembly
				;;
			'no-fft')
				set -- "$@" --disable-fft
				;;
			'old-fft-full')
				set -- "$@" --enable-old-fft-full
				;;
			'nails')
				set -- "$@" --enable-nails
				;;
			'no-pic')
				set -- "$@" --without-pic
				;;
			'no-readline')
				set -- "$@" --without-readline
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
