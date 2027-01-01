. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --disable-silent-rules --disable-fuzzing --disable-debug --disable-optimizations --disable-asan --disable-static --disable-utempter --enable-utf8proc --disable-cgroups --disable-sixel --disable-jemalloc --enable-option-checking=fatal --disable-dependency-tracking --disable-systemd
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'systemd')
				set -- "$@" --enable-systemd
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'fuzzing')
				set -- "$@" --enable-fuzzing
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'optimizations')
				set -- "$@" --enable-optimizations
				;;
			'asan')
				set -- "$@" --enable-asan
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'utempter')
				set -- "$@" --enable-utempter
				;;
			'no-utf8proc')
				set -- "$@" --disable-utf8proc
				;;
			'cgroups')
				set -- "$@" --enable-cgroups
				;;
			'sixel')
				set -- "$@" --enable-sixel
				;;
			'jemalloc')
				set -- "$@" --enable-jemalloc
				;;
			'manpages')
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
	sed -i '/LIBS="$LIBS -lncurses"/d' configure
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
