. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	for flag in $CXXFLAGS; do
		case "$flag" in
			-stdlib=*)
				CXX="$CXX $flag"
				;;
		esac
	done

	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --with-shared --without-normal --without-debug --without-profile --with-cxx --with-cxx-binding --with-cxx-shared --with-progs --without-manpages --without-tests --without-ada --without-termlib --without-ticlib --without-gpm --without-pcre2 --without-pthread --without-dmalloc --disable-rpath --disable-pc-files --disable-termcap --disable-sp-funcs --disable-term-driver --disable-const --disable-ext-colors --disable-ext-mouse --disable-ext-putwin --disable-sigwinch --disable-reentrant --disable-weak-symbols --enable-widec --enable-db-install --enable-ext-funcs

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-shared')
				set -- "$@" --without-shared
				;;
			'static')
				set -- "$@" --with-normal
				;;
			'debug')
				set -- "$@" --with-debug
				;;
			'profile')
				set -- "$@" --with-profile
				;;
			'no-cxx')
				set -- "$@" --without-cxx
				;;
			'no-cxx-binding')
				set -- "$@" --without-cxx-binding
				;;
			'no-cxx-shared')
				set -- "$@" --without-cxx-shared
				;;
			'no-progs')
				set -- "$@" --without-progs
				;;
			'manpages')
				set -- "$@" --with-manpages
				;;
			'tests')
				set -- "$@" --with-tests
				;;
			'ada')
				set -- "$@" --with-ada
				;;
			'termlib')
				set -- "$@" --with-termlib
				;;
			'ticlib')
				set -- "$@" --with-ticlib
				;;
			'gpm')
				set -- "$@" --with-gpm
				;;
			'pcre2')
				set -- "$@" --with-pcre2
				;;
			'pthread')
				set -- "$@" --with-pthread
				;;
			'dmalloc')
				set -- "$@" --with-dmalloc
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'no-largefile')
				set -- "$@" --disable-largefile
				;;
			'pc-files')
				set -- "$@" --enable-pc-files
				;;
			'termcap')
				set -- "$@" --enable-termcap
				;;
			'sp-funcs')
				set -- "$@" --enable-sp-funcs
				;;
			'term-driver')
				set -- "$@" --enable-term-driver
				;;
			'const')
				set -- "$@" --enable-const
				;;
			'ext-colors')
				set -- "$@" --enable-ext-colors
				;;
			'ext-mouse')
				set -- "$@" --enable-ext-mouse
				;;
			'ext-putwin')
				set -- "$@" --enable-ext-putwin
				;;
			'sigwinch')
				set -- "$@" --enable-sigwinch
				;;
			'reentrant')
				set -- "$@" --enable-reentrant
				;;
			'weak-symbols')
				set -- "$@" --enable-weak-symbols
				;;
			'no-widec')
				set -- "$@" --disable-widec
				;;
			'no-db-install')
				set -- "$@" --disable-db-install
				;;
			'no-ext-funcs')
				set -- "$@" --disable-ext-funcs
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
