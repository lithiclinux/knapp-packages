. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --disable-nls --disable-rpath --disable-case-insensitive-file-system --disable-largefile --disable-year2038 --disable-silent-rules --disable-load --disable-posix-spawn --without-dmalloc --without-guile --enable-job-server

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'case-insensitive-file-system')
				set -- "$@" --enable-case-insensitive-file-system
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'load')
				set -- "$@" --enable-load
				;;
			'posix-spawn')
				set -- "$@" --enable-posix-spawn
				;;
			'dmalloc')
				set -- "$@" --with-dmalloc
				;;
			'guile')
				set -- "$@" --with-guile
				;;
			'no-job-server')
				set -- "$@" --disable-job-server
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
