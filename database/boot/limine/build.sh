. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-all --disable-bios --disable-bios-cd --disable-bios-pxe --disable-uefi-ia32 --enable-uefi-x86-64 --disable-uefi-aarch64 --disable-uefi-riscv64 --disable-uefi-loongarch64 --disable-uefi-cd --disable-werror

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'all')
				set -- "$@" --enable-all --enable-bios --enable-bios-cd --enable-bios-pxe --enable-uefi-ia32 --enable-uefi-aarch64 --enable-uefi-riscv64 --enable-uefi-loongarch64 --enable-uefi-cd
				;;
			'bios')
				set -- "$@" --enable-bios
				;;
			'bios-cd')
				set -- "$@" --enable-bios-cd
				;;
			'bios-pxe')
				set -- "$@" --enable-bios-pxe
				;;
			'uefi-ia32')
				set -- "$@" --enable-uefi-ia32
				;;
			'no-uefi-x86-64')
				set -- "$@" --disable-uefi-x86-64
				;;
			'uefi-aarch64')
				set -- "$@" --enable-uefi-aarch64
				;;
			'uefi-riscv64')
				set -- "$@" --enable-uefi-riscv64
				;;
			'uefi-loongarch64')
				set -- "$@" --enable-uefi-loongarch64
				;;
			'uefi-cd')
				set -- "$@" --enable-uefi-cd
				;;
			'werror')
				set -- "$@" --enable-werror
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
		rm -rf "$DESTDIR$PREFIX/share/doc/limine"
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
