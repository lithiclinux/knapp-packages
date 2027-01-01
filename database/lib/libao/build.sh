. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --without-x --disable-roar-default-slp --disable-wmm --disable-esd --disable-esdtest --enable-alsa --disable-alsa-mmap --disable-broken-oss --disable-arts --disable-nas --disable-pulse --disable-silent-rules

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
			'x')
				set -- "$@" --with-x
				;;
			'roar-default-slp')
				set -- "$@" --enable-roar-default-slp
				;;
			'wmm')
				set -- "$@" --enable-wmm
				;;
			'esd')
				set -- "$@" --enable-esd
				;;
			'esdtest')
				set -- "$@" --enable-esdtest
				;;
			'no-alsa')
				set -- "$@" --disable-alsa
				;;
			'alsa-mmap')
				set -- "$@" --enable-alsa-mmap
				;;
			'broken-oss')
				set -- "$@" --enable-broken-oss
				;;
			'arts')
				set -- "$@" --enable-arts
				;;
			'nas')
				set -- "$@" --enable-nas
				;;
			'pulse')
				set -- "$@" --enable-pulse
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
