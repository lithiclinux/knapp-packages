. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" -Dlibwacom=false -Dmtdev=true -Ddebug-gui=false -Dinstall-tests=false -Dcoverity=false -Dinternal-event-debugging=false -Dautoload-plugins=false -Dlua-plugins=disabled -Dzshcompletiondir=no -Ddocumentation=false -Dtests=false

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'libwacom')
				set -- "$@" -Dlibwacom=true
				;;
			'no-mtdev')
				set -- "$@" -Dmtdev=false
				;;
			'debug-gui')
				set -- "$@" -Ddebug-gui=true
				;;
			'install-tests')
				set -- "$@" -Dinstall-tests=true
				;;
			'coverity')
				set -- "$@" -Dcoverity=true
				;;
			'internal-event-debugging')
				set -- "$@" -Dinternal-event-debugging=true
				;;
			'autoload-plugins')
				set -- "$@" -Dautoload-plugins=true
				;;
			'lua-plugins')
				set -- "$@" -Dlua-plugins=enabled
				;;
			'zsh-completion')
				set -- "$@" -Dzshcompletiondir="$PREFIX/share/zsh/site-functions"
				;;
			'documentation')
				set -- "$@" -Ddocumentation=true
				;;
			'tests')
				set -- "$@" -Dtests=true
				;;
			'manpages')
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
