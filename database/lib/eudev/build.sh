. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --sysconfdir=/etc CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-kmod --enable-hwdb --enable-programs --disable-split-usr --disable-rule-generator --disable-mtd_probe --disable-blkid --enable-shared --disable-static --disable-selinux --disable-manpages --disable-largefile --disable-silent-rules --with-pic

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-kmod')
				set -- "$@" --disable-kmod
				;;
			'no-hwdb')
				set -- "$@" --disable-hwdb
				;;
			'no-programs')
				set -- "$@" --disable-programs
				;;
			'split-usr')
				set -- "$@" --enable-split-usr
				;;
			'rule-generator')
				set -- "$@" --enable-rule-generator
				;;
			'mtd_probe')
				set -- "$@" --enable-mtd_probe
				;;
			'blkid')
				set -- "$@" --enable-blkid
				;;
			'no-shared')
				set -- "$@" --disable-shared
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'selinux')
				set -- "$@" --enable-selinux
				;;
			'manpages')
				set -- "$@" --enable-manpages
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'no-pic')
				set -- "$@" --without-pic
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
