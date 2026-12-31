. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir="$PREFIX/lib" --buildtype=release --wrap-mode=nodownload -Dopenmp=disabled -Dtimers=false -Dgnuplot=false -Dgtk=disabled -Dlibpng=disabled -Dtests=disabled -Ddemos=disabled

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-mmx')
				set -- "$@" -Dmmx=disabled
				;;
			'no-sse2')
				set -- "$@" -Dsse2=disabled
				;;
			'no-ssse3')
				set -- "$@" -Dssse3=disabled
				;;
			'no-vmx')
				set -- "$@" -Dvmx=disabled
				;;
			'no-loongson-mmi')
				set -- "$@" -Dloongson-mmi=disabled
				;;
			'no-arm-simd')
				set -- "$@" -Darm-simd=disabled
				;;
			'no-neon')
				set -- "$@" -Dneon=disabled
				;;
			'no-a64-neon')
				set -- "$@" -Da64-neon=disabled
				;;
			'no-mips-dspr2')
				set -- "$@" -Dmips-dspr2=disabled
				;;
			'no-rvv')
				set -- "$@" -Drvv=disabled
				;;
			'no-gnu-inline-asm')
				set -- "$@" -Dgnu-inline-asm=disabled
				;;
			'no-tls')
				set -- "$@" -Dtls=disabled
				;;
			'openmp')
				set -- "$@" -Dopenmp=enabled
				;;
			'timers')
				set -- "$@" -Dtimers=true
				;;
			'gnuplot')
				set -- "$@" -Dgnuplot=true
				;;
			'gtk')
				set -- "$@" -Dgtk=enabled
				;;
			'libpng')
				set -- "$@" -Dlibpng=enabled
				;;
			'tests')
				set -- "$@" -Dtests=enabled
				;;
			'demos')
				set -- "$@" -Ddemos=enabled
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
	CC="$CC" CFLAGS="$CFLAGS" meson setup build "$@" || exit 1
	ninja -C build "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET" || exit 1
	cd build || exit 1
	if ! DESTDIR="$DESTDIR" meson install --no-rebuild; then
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
