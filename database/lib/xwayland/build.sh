. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir=lib --buildtype=plain --wrap-mode=nodownload -Dglamor=true -Dglx=true -Ddrm=true -Ddpms=true -Dscreensaver=true -Dxres=true -Dxace=true -Dxinerama=true -Dxv=true -Dxdmcp=true -Dxdm-auth-1=true -Dlisten_unix=true -Dlisten_local=true -Ddri3=true -Dipv6=true -Dinput_thread=true -Dmitshm=true -Dxvfb=false -Dsecure-rpc=false -Dxf86bigfont=false -Dxcsecurity=false -Ddtrace=false -Dlibunwind=false -Dlisten_tcp=false -Dsystemd_notify=false -Dxselinux=false -Dlibdecor=false -Ddocs=false -Ddevel-docs=false -Ddocs-pdf=false -Dxwayland_ei=false -Dsha1=libnettle

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-glamor')
				set -- "$@" -Dglamor=false
				;;
			'no-glx')
				set -- "$@" -Dglx=false
				;;
			'no-drm')
				set -- "$@" -Ddrm=false
				;;
			'no-dpms')
				set -- "$@" -Ddpms=false
				;;
			'no-screensaver')
				set -- "$@" -Dscreensaver=false
				;;
			'no-xres')
				set -- "$@" -Dxres=false
				;;
			'no-xace')
				set -- "$@" -Dxace=false
				;;
			'no-xinerama')
				set -- "$@" -Dxinerama=false
				;;
			'no-xv')
				set -- "$@" -Dxv=false
				;;
			'no-xdmcp')
				set -- "$@" -Dxdmcp=false
				;;
			'no-xdm-auth-1')
				set -- "$@" -Dxdm-auth-1=false
				;;
			'no-listen-unix')
				set -- "$@" -Dlisten_unix=false
				;;
			'no-listen-local')
				set -- "$@" -Dlisten_local=false
				;;
			'no-dri3')
				set -- "$@" -Ddri3=false
				;;
			'no-ipv6')
				set -- "$@" -Dipv6=false
				;;
			'no-input-thread')
				set -- "$@" -Dinput_thread=false
				;;
			'no-mitshm')
				set -- "$@" -Dmitshm=false
				;;
			'xvfb')
				set -- "$@" -Dxvfb=true
				;;
			'secure-rpc')
				set -- "$@" -Dsecure-rpc=true
				;;
			'xf86bigfont')
				set -- "$@" -Dxf86bigfont=true
				;;
			'xcsecurity')
				set -- "$@" -Dxcsecurity=true
				;;
			'dtrace')
				set -- "$@" -Ddtrace=true
				;;
			'libunwind')
				set -- "$@" -Dlibunwind=true
				;;
			'listen-tcp')
				set -- "$@" -Dlisten_tcp=true
				;;
			'systemd-notify')
				set -- "$@" -Dsystemd_notify=true
				;;
			'xselinux')
				set -- "$@" -Dxselinux=true
				;;
			'libdecor')
				set -- "$@" -Dlibdecor=true
				;;
			'docs')
				set -- "$@" -Ddocs=true
				;;
			'devel-docs')
				set -- "$@" -Ddevel-docs=true
				;;
			'docs-pdf')
				set -- "$@" -Ddocs-pdf=true
				;;
			'xwayland-ei')
				set -- "$@" -Dxwayland_ei=socket
				;;
			'sha1-libmd')
				set -- "$@" -Dsha1=libmd
				;;
			'sha1-libcrypto')
				set -- "$@" -Dsha1=libcrypto
				;;
			'sha1-libgcrypt')
				set -- "$@" -Dsha1=libgcrypt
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
	CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" meson setup build "$@" || exit 1
	ninja -C build "-j$JOBS" || exit 1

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
