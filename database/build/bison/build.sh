. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --disable-silent-rules --disable-largefile --disable-year2038 --disable-rpath --disable-yacc --disable-nls --disable-assert --enable-relocatable

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'yacc')
				set -- "$@" --enable-yacc
				;;
			'assert')
				set -- "$@" --enable-assert
				;;
			'no-relocatable')
				set -- "$@" --disable-relocatable
				;;
			'nls')
				set -- "$@" --enable-nls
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
