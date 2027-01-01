. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --disable-silent-rules --disable-maintainer-mode --with-pic --enable-pcre2-8 --disable-pcre2-16 --disable-pcre2-32 --disable-debug --disable-jit --disable-jit-sealloc --enable-pcre2grep-jit --enable-pcre2grep-callout --enable-pcre2grep-callout-fork --disable-rebuild-chartables --enable-unicode --disable-bsr-anycrlf --disable-never-backslash-C --disable-pcre2grep-libz --disable-pcre2grep-libbz2 --disable-pcre2test-libedit --disable-pcre2test-libreadline --disable-valgrind --disable-coverage --disable-Werror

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
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'maintainer-mode')
				set -- "$@" --enable-maintainer-mode
				;;
			'no-largefile')
				set -- "$@" --disable-largefile
				;;
			'no-symvers')
				set -- "$@" --disable-symvers
				;;
			'no-pic')
				set -- "$@" --without-pic
				;;
			'no-pcre2-8')
				set -- "$@" --disable-pcre2-8
				;;
			'pcre2-16')
				set -- "$@" --enable-pcre2-16
				;;
			'pcre2-32')
				set -- "$@" --enable-pcre2-32
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'jit')
				set -- "$@" --enable-jit
				;;
			'jit-sealloc')
				set -- "$@" --enable-jit-sealloc
				;;
			'no-pcre2grep-jit')
				set -- "$@" --disable-pcre2grep-jit
				;;
			'no-pcre2grep-callout')
				set -- "$@" --disable-pcre2grep-callout
				;;
			'no-pcre2grep-callout-fork')
				set -- "$@" --disable-pcre2grep-callout-fork
				;;
			'rebuild-chartables')
				set -- "$@" --enable-rebuild-chartables
				;;
			'no-unicode')
				set -- "$@" --disable-unicode
				;;
			'newline-is-cr')
				set -- "$@" --enable-newline-is-cr
				;;
			'newline-is-crlf')
				set -- "$@" --enable-newline-is-crlf
				;;
			'newline-is-anycrlf')
				set -- "$@" --enable-newline-is-anycrlf
				;;
			'newline-is-any')
				set -- "$@" --enable-newline-is-any
				;;
			'newline-is-nul')
				set -- "$@" --enable-newline-is-nul
				;;
			'bsr-anycrlf')
				set -- "$@" --enable-bsr-anycrlf
				;;
			'never-backslash-C')
				set -- "$@" --enable-never-backslash-C
				;;
			'pcre2grep-libz')
				set -- "$@" --enable-pcre2grep-libz
				;;
			'pcre2grep-libbz2')
				set -- "$@" --enable-pcre2grep-libbz2
				;;
			'pcre2test-libedit')
				set -- "$@" --enable-pcre2test-libedit
				;;
			'pcre2test-libreadline')
				set -- "$@" --enable-pcre2test-libreadline
				;;
			'valgrind')
				set -- "$@" --enable-valgrind
				;;
			'coverage')
				set -- "$@" --enable-coverage
				;;
			'werror')
				set -- "$@" --enable-Werror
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
