. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-shared --enable-option-checking=fatal --disable-static-libpython-for-interpreter --disable-profiling --enable-gil --disable-pystats --disable-optimizations --disable-bolt --enable-safety --disable-slower-safety --disable-loadable-sqlite-extensions --enable-ipv6 --enable-epoll --disable-test-modules --without-pydebug --without-trace-refs --without-assertions --without-strict-overflow --with-frame-pointers --without-dsymutil --without-address-sanitizer --without-memory-sanitizer --without-undefined-behavior-sanitizer --without-thread-sanitizer --without-system-expat --with-system-libmpdec --with-decimal-contextvar --with-doc-strings --with-mimalloc --with-pymalloc --without-pymalloc-hugepages --with-c-locale-coercion --without-valgrind --without-dtrace --with-computed-gotos --without-tail-call-interp --without-remote-debug --without-lto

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
			'static-libpython-for-interpreter')
				set -- "$@" --enable-static-libpython-for-interpreter
				;;
			'profiling')
				set -- "$@" --enable-profiling
				;;
			'no-gil')
				set -- "$@" --disable-gil
				;;
			'pystats')
				set -- "$@" --enable-pystats
				;;
			'optimizations')
				set -- "$@" --enable-optimizations
				;;
			'bolt')
				set -- "$@" --enable-bolt
				;;
			'no-safety')
				set -- "$@" --disable-safety
				;;
			'slower-safety')
				set -- "$@" --enable-slower-safety
				;;
			'loadable-sqlite-extensions')
				set -- "$@" --enable-loadable-sqlite-extensions
				;;
			'no-ipv6')
				set -- "$@" --disable-ipv6
				;;
			'no-epoll')
				set -- "$@" --disable-epoll
				;;
			'test-modules')
				set -- "$@" --enable-test-modules
				;;
			'pydebug')
				set -- "$@" --with-pydebug
				;;
			'trace-refs')
				set -- "$@" --with-trace-refs
				;;
			'assertions')
				set -- "$@" --with-assertions
				;;
			'strict-overflow')
				set -- "$@" --with-strict-overflow
				;;
			'no-frame-pointers')
				set -- "$@" --without-frame-pointers
				;;
			'address-sanitizer')
				set -- "$@" --with-address-sanitizer
				;;
			'memory-sanitizer')
				set -- "$@" --with-memory-sanitizer
				;;
			'undefined-behavior-sanitizer')
				set -- "$@" --with-undefined-behavior-sanitizer
				;;
			'thread-sanitizer')
				set -- "$@" --with-thread-sanitizer
				;;
			'system-expat')
				set -- "$@" --with-system-expat
				;;
			'no-system-libmpdec')
				set -- "$@" --without-system-libmpdec
				;;
			'no-decimal-contextvar')
				set -- "$@" --without-decimal-contextvar
				;;
			'no-doc-strings')
				set -- "$@" --without-doc-strings
				;;
			'no-mimalloc')
				set -- "$@" --without-mimalloc
				;;
			'no-pymalloc')
				set -- "$@" --without-pymalloc
				;;
			'pymalloc-hugepages')
				set -- "$@" --with-pymalloc-hugepages
				;;
			'no-c-locale-coercion')
				set -- "$@" --without-c-locale-coercion
				;;
			'valgrind')
				set -- "$@" --with-valgrind
				;;
			'dtrace')
				set -- "$@" --with-dtrace
				;;
			'no-computed-gotos')
				set -- "$@" --without-computed-gotos
				;;
			'tail-call-interp')
				set -- "$@" --with-tail-call-interp
				;;
			'remote-debug')
				set -- "$@" --with-remote-debug
				;;
			'lto')
				set -- "$@" --with-lto
				;;
			'no-readline')
				set -- "$@" --without-readline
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
	./configure "$@" || exit 1
	make "-j$JOBS" || exit 1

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
