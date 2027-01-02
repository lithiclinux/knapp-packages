. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir=lib --buildtype=plain --wrap-mode=nodownload -Dxwayland=disabled -Dxcb-errors=disabled -Dcolor-management=disabled -Dlibliftoff=disabled -Dexamples=false -Dwerror=false

	gles2='gles2'
	vulkan=''
	drm='drm'
	libinput='libinput'
	x11=''
	gbm='gbm'
	udmabuf=''
	session='enabled'

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'xwayland')
				set -- "$@" -Dxwayland=enabled
				;;
			'xcb-errors')
				set -- "$@" -Dxcb-errors=enabled
				;;
			'no-gles2')
				gles2=''
				;;
			'vulkan')
				vulkan='vulkan'
				;;
			'no-drm')
				drm=''
				;;
			'no-libinput')
				libinput=''
				;;
			'x11')
				x11='x11'
				;;
			'no-gbm')
				gbm=''
				;;
			'udmabuf')
				udmabuf='udmabuf'
				;;
			'no-session')
				session='disabled'
				;;
			'color-management')
				set -- "$@" -Dcolor-management=enabled
				;;
			'libliftoff')
				set -- "$@" -Dlibliftoff=enabled
				;;
			'examples')
				set -- "$@" -Dexamples=true
				;;
			'werror')
				set -- "$@" -Dwerror=true
				;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	# junta os itens nao vazios com virgula
	join()
	{
		list=''
		for item in "$@"; do
			if [ -n "$item" ]; then
				list="${list:+$list,}$item"
			fi
		done
		printf '%s' "$list"
	}

	set -- "$@" \
		-Drenderers="$(join "$gles2" "$vulkan")" \
		-Dbackends="$(join "$drm" "$libinput" "$x11")" \
		-Dallocators="$(join "$gbm" "$udmabuf")" \
		-Dsession="$session"

	cd "$TARGET" || exit 1
	CC="$CC" CFLAGS="$CFLAGS" meson setup build "$@" || exit 1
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
