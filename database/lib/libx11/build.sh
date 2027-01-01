. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --without-lint --without-perl --without-launchd --without-xsltproc --without-fop --without-xmlto --disable-xlocaledir --disable-loadable-i18n --disable-local-transport --enable-ipv6 --disable-strict-compilation --disable-largefile --enable-selective-werror --disable-silent-rules --disable-year2038 --disable-lint-library --enable-malloc0returnsnull --enable-xkb --enable-xf86bigfont --enable-xcms --enable-xlocale --enable-loadable-xcursor --enable-unix-transport --enable-tcp-transport --enable-specs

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
			'perl')
				set -- "$@" --with-perl
				;;
			'launchd')
				set -- "$@" --with-launchd
				;;
			'xsltproc')
				set -- "$@" --with-xsltproc
				;;
			'fop')
				set -- "$@" --with-fop
				;;
			'xmlto')
				set -- "$@" --with-xmlto
				;;
			'xlocaledir')
				set -- "$@" --enable-xlocaledir
				;;
			'loadable-i18n')
				set -- "$@" --enable-loadable-i18n
				;;
			'local-transport')
				set -- "$@" --enable-local-transport
				;;
			'no-ipv6')
				set -- "$@" --disable-ipv6
				;;
			'strict-compilation')
				set -- "$@" --enable-strict-compilation
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'no-selective-werror')
				set -- "$@" --disable-selective-werror
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'lint-library')
				set -- "$@" --enable-lint-library
				;;
			'no-malloc0returnsnull')
				set -- "$@" --disable-malloc0returnsnull
				;;
			'no-xkb')
				set -- "$@" --disable-xkb
				;;
			'no-xf86bigfont')
				set -- "$@" --disable-xf86bigfont
				;;
			'no-xcms')
				set -- "$@" --disable-xcms
				;;
			'no-xlocale')
				set -- "$@" --disable-xlocale
				;;
			'no-loadable-xcursor')
				set -- "$@" --disable-loadable-xcursor
				;;
			'no-unix-transport')
				set -- "$@" --disable-unix-transport
				;;
			'no-tcp-transport')
				set -- "$@" --disable-tcp-transport
				;;
			'no-specs')
				set -- "$@" --disable-specs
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
