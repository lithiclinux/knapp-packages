. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --without-xmlto --without-fop --without-xsltproc --without-lint --disable-lint-library --disable-strict-compilation --disable-silent-rules --enable-specs --enable-malloc0returnsnull --enable-selective-werror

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
			'xmlto')
				set -- "$@" --with-xmlto
				;;
			'fop')
				set -- "$@" --with-fop
				;;
			'xsltproc')
				set -- "$@" --with-xsltproc
				;;
			'lint')
				set -- "$@" --with-lint
				;;
			'lint-library')
				set -- "$@" --enable-lint-library
				;;
			'strict-compilation')
				set -- "$@" --enable-strict-compilation
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'no-specs')
				set -- "$@" --disable-specs
				;;
			'no-malloc0returnsnull')
				set -- "$@" --disable-malloc0returnsnull
				;;
			'no-selective-werror')
				set -- "$@" --disable-selective-werror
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
