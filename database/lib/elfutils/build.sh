. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CXX="$CXX" CXXFLAGS="$CXXFLAGS" CFLAGS="$CFLAGS -Wno-error -DFNM_EXTMATCH=0" --enable-option-checking=fatal --disable-dependency-tracking --disable-libdebuginfod --disable-debuginfod --without-biarch --without-libarchive --with-zlib --without-bzlib --without-lzma --with-zstd --disable-stackprof --disable-year2038 --enable-demangler --disable-textrelcheck --disable-symbol-versioning --disable-nls --disable-rpath --disable-sanitize-memory --disable-largefile --disable-debugpred --disable-gprof --disable-gcov --disable-sanitize-undefined --disable-sanitize-address --disable-helgrind --disable-valgrind --disable-silent-rules

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'libdebuginfod')
				set -- "$@" --enable-libdebuginfod
				;;
			'debuginfod')
				set -- "$@" --enable-debuginfod
				;;
			'biarch')
				set -- "$@" --with-biarch
				;;
			'libarchive')
				set -- "$@" --with-libarchive
				;;
			'no-zlib')
				set -- "$@" --without-zlib
				;;
			'bzlib')
				set -- "$@" --with-bzlib
				;;
			'lzma')
				set -- "$@" --with-lzma
				;;
			'no-zstd')
				set -- "$@" --without-zstd
				;;
			'stackprof')
				set -- "$@" --enable-stackprof
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'no-demangler')
				set -- "$@" --disable-demangler
				;;
			'textrelcheck')
				set -- "$@" --enable-textrelcheck
				;;
			'symbol-versioning')
				set -- "$@" --enable-symbol-versioning
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'sanitize-memory')
				set -- "$@" --enable-sanitize-memory
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'debugpred')
				set -- "$@" --enable-debugpred
				;;
			'gprof')
				set -- "$@" --enable-gprof
				;;
			'gcov')
				set -- "$@" --enable-gcov
				;;
			'sanitize-undefined')
				set -- "$@" --enable-sanitize-undefined
				;;
			'sanitize-address')
				set -- "$@" --enable-sanitize-address
				;;
			'helgrind')
				set -- "$@" --enable-helgrind
				;;
			'valgrind')
				set -- "$@" --enable-valgrind
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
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
