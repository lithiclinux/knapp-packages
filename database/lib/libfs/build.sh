. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --without-lint --enable-selective-werror --disable-strict-compilation --enable-malloc0returnsnull --enable-unix-transport --enable-tcp-transport --enable-ipv6 --disable-local-transport --disable-lint-library --disable-silent-rules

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
			'lint')
				set -- "$@" --with-lint
				;;
			'no-selective-werror')
				set -- "$@" --disable-selective-werror
				;;
			'strict-compilation')
				set -- "$@" --enable-strict-compilation
				;;
			'no-malloc0returnsnull')
				set -- "$@" --disable-malloc0returnsnull
				;;
			'no-unix-transport')
				set -- "$@" --disable-unix-transport
				;;
			'no-tcp-transport')
				set -- "$@" --disable-tcp-transport
				;;
			'no-ipv6')
				set -- "$@" --disable-ipv6
				;;
			'local-transport')
				set -- "$@" --enable-local-transport
				;;
			'lint-library')
				set -- "$@" --enable-lint-library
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
