. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" -Dasserts=false -Dchecks=true -Dintrusive_tests=false -Dinstalled_tests=false -Dtools=true -Dtraditional_activation=true -Dverbose_mode=false -Ddoxygen_docs=disabled -Dxml_docs=disabled -Dducktype_docs=disabled
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'doxygen-doc')
				set -- "$@" -Ddoxygen_docs=enabled
				;;
			'xml-docs')
				set -- "$@" -Dxml_docs=enabled
				;;
			'ducktype-docs')
				set -- "$@" -Dducktype_docs=enabled
				;;
			'asserts')
				set -- "$@" -Dasserts=true
				;;
			'no-checks')
				set -- "$@" -Dchecks=false
				;;
			'intrusive-tests')
				set -- "$@" -Dintrusive_tests=true
				;;
			'installed-tests')
				set -- "$@" -Dinstalled_tests=true
				;;
			'no-tools')
				set -- "$@" -Dtools=false
				;;
			'verbose-mode')
				set -- "$@" -Dverbose_mode=true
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
	mkdir build || exit 1
	cd build || exit 1
	CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" meson setup "$@" || exit 1
	ninja "-j$JOBS" || exit 1
	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	: "${DESTDIR:?install_package: DESTDIR not set}"

	cd "$TARGET" || exit 1
	cd build || exit 1
	if ! DESTDIR="$DESTDIR" ninja install; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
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
