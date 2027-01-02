. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" --libdir=lib --buildtype=plain --wrap-mode=nodownload -Denable-x11=true -Denable-wayland=true -Denable-xkbregistry=true -Denable-tools=true -Denable-docs=false -Denable-cool-uris=false -Denable-bash-completion=false

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-x11')
				set -- "$@" -Denable-x11=false
				;;
			'no-wayland')
				set -- "$@" -Denable-wayland=false
				;;
			'no-xkbregistry')
				set -- "$@" -Denable-xkbregistry=false
				;;
			'no-tools')
				set -- "$@" -Denable-tools=false
				;;
			'docs')
				set -- "$@" -Denable-docs=true
				;;
			'cool-uris')
				set -- "$@" -Denable-cool-uris=true
				;;
			'bash-completion')
				set -- "$@" -Denable-bash-completion=true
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
