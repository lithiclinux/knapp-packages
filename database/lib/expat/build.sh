. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --enable-pic --disable-silent-rules --disable-maintainer-mode --disable-symbol-versioning --disable-jobserver --disable-cxx-stdlib --enable-xml-context --with-xmlwf --without-examples --without-tests --without-docbook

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
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'maintainer-mode')
				set -- "$@" --enable-maintainer-mode
				;;
			'symbol-versioning')
				set -- "$@" --enable-symbol-versioning
				;;
			'jobserver')
				set -- "$@" --enable-jobserver
				;;
			'cxx-stdlib')
				set -- "$@" --enable-cxx-stdlib
				;;
			'no-xml-context')
				set -- "$@" --disable-xml-context
				;;
			'no-xmlwf')
				set -- "$@" --without-xmlwf
				;;
			'examples')
				set -- "$@" --with-examples
				;;
			'tests')
				set -- "$@" --with-tests
				;;
			'docbook')
				set -- "$@" --with-docbook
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
