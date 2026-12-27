. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --enable-option-checking=fatal --enable-fail-if-missing --enable-gui=no --without-x --without-wayland --enable-luainterp=no --without-luajit --disable-cscope --enable-multibyte --disable-xim --disable-fontset --disable-year2038 --disable-largefile --disable-nls --disable-acl --enable-gpm=no --disable-netbeans --disable-channel --disable-canberra --disable-libsodium --disable-selinux --disable-smack

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'gui')
				set -- "$@" --enable-gui=auto
				;;
			'x')
				set -- "$@" --with-x
				;;
			'wayland')
				set -- "$@" --with-wayland
				;;
			'lua')
				set -- "$@" --enable-luainterp=yes
				;;
			'luajit')
				set -- "$@" --with-luajit
				;;
			'cscope')
				set -- "$@" --enable-cscope
				;;
			'no-multibyte')
				set -- "$@" --disable-multibyte
				;;
			'xim')
				set -- "$@" --enable-xim
				;;
			'fontset')
				set -- "$@" --enable-fontset
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'acl')
				set -- "$@" --enable-acl
				;;
			'gpm')
				set -- "$@" --enable-gpm=yes
				;;
			'netbeans')
				set -- "$@" --enable-netbeans
				;;
			'channel')
				set -- "$@" --enable-channel
				;;
			'canberra')
				set -- "$@" --enable-canberra
				;;
			'libsodium')
				set -- "$@" --enable-libsodium
				;;
			'selinux')
				set -- "$@" --enable-selinux
				;;
			'smack')
				set -- "$@" --enable-smack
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
