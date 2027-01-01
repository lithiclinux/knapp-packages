. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --disable-silent-rules --disable-strict-compilation --enable-selective-werror --without-xmlto --without-fop --without-xsltproc --without-perl --without-glib --enable-specs --enable-malloc0returnsnull --enable-xkb --enable-const --disable-geo-tattler --disable-unit-tests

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
			'strict-compilation')
				set -- "$@" --enable-strict-compilation
				;;
			'no-selective-werror')
				set -- "$@" --disable-selective-werror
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
			'perl')
				set -- "$@" --with-perl
				;;
			'glib')
				set -- "$@" --with-glib
				;;
			'no-specs')
				set -- "$@" --disable-specs
				;;
			'no-malloc0returnsnull')
				set -- "$@" --disable-malloc0returnsnull
				;;
			'no-xkb')
				set -- "$@" --disable-xkb
				;;
			'no-const')
				set -- "$@" --disable-const
				;;
			'geo-tattler')
				set -- "$@" --enable-geo-tattler
				;;
			'unit-tests')
				set -- "$@" --enable-unit-tests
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
