. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --with-pic --disable-silent-rules --enable-selective-werror --disable-strict-compilation --disable-devel-docs --without-doxygen --enable-composite --enable-damage --enable-dbe --enable-dpms --enable-dri2 --enable-dri3 --enable-glx --enable-present --enable-randr --enable-record --enable-render --enable-resource --enable-screensaver --enable-shape --enable-shm --enable-sync --enable-xfixes --enable-xfree86-dri --enable-xinerama --enable-xinput --enable-xkb --enable-xtest --enable-xv --enable-xvmc --disable-ge --disable-xevie --disable-xprint --disable-selinux --without-serverside-support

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
				set -- "$@" --without-pic
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'no-largefile')
				set -- "$@" --disable-largefile
				;;
			'no-selective-werror')
				set -- "$@" --disable-selective-werror
				;;
			'strict-compilation')
				set -- "$@" --enable-strict-compilation
				;;
			'devel-docs')
				set -- "$@" --enable-devel-docs
				;;
			'doxygen')
				set -- "$@" --with-doxygen
				;;
			'no-composite')
				set -- "$@" --disable-composite
				;;
			'no-damage')
				set -- "$@" --disable-damage
				;;
			'no-dbe')
				set -- "$@" --disable-dbe
				;;
			'no-dpms')
				set -- "$@" --disable-dpms
				;;
			'no-dri2')
				set -- "$@" --disable-dri2
				;;
			'no-dri3')
				set -- "$@" --disable-dri3
				;;
			'no-glx')
				set -- "$@" --disable-glx
				;;
			'no-present')
				set -- "$@" --disable-present
				;;
			'no-randr')
				set -- "$@" --disable-randr
				;;
			'no-record')
				set -- "$@" --disable-record
				;;
			'no-render')
				set -- "$@" --disable-render
				;;
			'no-resource')
				set -- "$@" --disable-resource
				;;
			'no-screensaver')
				set -- "$@" --disable-screensaver
				;;
			'no-shape')
				set -- "$@" --disable-shape
				;;
			'no-shm')
				set -- "$@" --disable-shm
				;;
			'no-sync')
				set -- "$@" --disable-sync
				;;
			'no-xfixes')
				set -- "$@" --disable-xfixes
				;;
			'no-xfree86-dri')
				set -- "$@" --disable-xfree86-dri
				;;
			'no-xinerama')
				set -- "$@" --disable-xinerama
				;;
			'no-xinput')
				set -- "$@" --disable-xinput
				;;
			'no-xkb')
				set -- "$@" --disable-xkb
				;;
			'no-xtest')
				set -- "$@" --disable-xtest
				;;
			'no-xv')
				set -- "$@" --disable-xv
				;;
			'no-xvmc')
				set -- "$@" --disable-xvmc
				;;
			'ge')
				set -- "$@" --enable-ge
				;;
			'xevie')
				set -- "$@" --enable-xevie
				;;
			'xprint')
				set -- "$@" --enable-xprint
				;;
			'selinux')
				set -- "$@" --enable-selinux
				;;
			'serverside-support')
				set -- "$@" --with-serverside-support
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
