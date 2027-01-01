. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --without-libarchive --disable-libuuid --disable-libblkid --disable-subset --disable-backtrace --enable-debugfs --disable-imager --enable-resizer --disable-defrag --disable-fsck --disable-e2initrd-helper --disable-tls --disable-uuidd --disable-mmp --disable-tdb --disable-bmap-stats --disable-bmap-stats-ops --disable-nls --disable-rpath --disable-largefile --disable-fuse2fs --disable-lto --disable-ubsan --disable-addrsan --disable-threadsan --disable-fuzzing --disable-year2038 --disable-profile --disable-gcov --disable-hardening --disable-jbd-debug --disable-blkid-debug --disable-testio-debug --enable-elf-shlibs --enable-symlink-install --enable-relative-symlinks --enable-symlink-build --enable-option-checking=fatal

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'libarchive')
				set -- "$@" --with-libarchive
				;;
			'diet-libc')
				set -- "$@" --with-diet-libc
				;;
			'bundled-libuuid')
				set -- "$@" --enable-libuuid
				;;
			'bundled-libblkid')
				set -- "$@" --enable-libblkid
				;;
			'subset')
				set -- "$@" --enable-subset
				;;
			'backtrace')
				set -- "$@" --enable-backtrace
				;;
			'no-debugfs')
				set -- "$@" --disable-debugfs
				;;
			'imager')
				set -- "$@" --enable-imager
				;;
			'no-resizer')
				set -- "$@" --disable-resizer
				;;
			'defrag')
				set -- "$@" --enable-defrag
				;;
			'fsck')
				set -- "$@" --enable-fsck
				;;
			'e2initrd-helper')
				set -- "$@" --enable-e2initrd-helper
				;;
			'tls')
				set -- "$@" --enable-tls
				;;
			'uuidd')
				set -- "$@" --enable-uuidd
				;;
			'mmp')
				set -- "$@" --enable-mmp
				;;
			'tdb')
				set -- "$@" --enable-tdb
				;;
			'bmap-stats')
				set -- "$@" --enable-bmap-stats
				;;
			'bmap-stats-ops')
				set -- "$@" --enable-bmap-stats-ops
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'fuse2fs')
				set -- "$@" --enable-fuse2fs
				;;
			'lto')
				set -- "$@" --enable-lto
				;;
			'ubsan')
				set -- "$@" --enable-ubsan
				;;
			'addrsan')
				set -- "$@" --enable-addrsan
				;;
			'threadsan')
				set -- "$@" --enable-threadsan
				;;
			'fuzzing')
				set -- "$@" --enable-fuzzing
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'profile')
				set -- "$@" --enable-profile
				;;
			'gcov')
				set -- "$@" --enable-gcov
				;;
			'hardening')
				set -- "$@" --enable-hardening
				;;
			'jbd-debug')
				set -- "$@" --enable-jbd-debug
				;;
			'blkid-debug')
				set -- "$@" --enable-blkid-debug
				;;
			'testio-debug')
				set -- "$@" --enable-testio-debug
				;;
			'no-elf-shlibs')
				set -- "$@" --disable-elf-shlibs
				;;
			'no-symlink-install')
				set -- "$@" --disable-symlink-install
				;;
			'no-relative-symlinks')
				set -- "$@" --disable-relative-symlinks
				;;
			'no-symlink-build')
				set -- "$@" --disable-symlink-build
				;;
			'manpages')
				;;
			'docs')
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

	if ! grep -qw manpages "$BUILD_LOGS/build_attributes"; then
		rm -rf "$DESTDIR$PREFIX/share/man"
	fi

	if ! grep -qw docs "$BUILD_LOGS/build_attributes"; then
		rm -rf "$DESTDIR$PREFIX/share/doc" "$DESTDIR$PREFIX/share/info"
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
