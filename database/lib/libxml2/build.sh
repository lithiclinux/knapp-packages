. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --disable-silent-rules --enable-shared --disable-static --with-pic --disable-maintainer-mode --with-c14n --with-catalog --with-debug --with-html --with-iconv --with-iso8859x --with-modules --with-output --with-pattern --with-push --with-reader --with-regexps --with-relaxng --with-sax1 --with-schemas --with-threads --with-valid --with-writer --with-xinclude --with-xpath --with-xptr --without-docs --without-history --without-readline --without-http --without-icu --without-python --without-schematron --without-thread-alloc --without-zlib --without-minimum --without-legacy --without-tls

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'no-shared')
				set -- "$@" --disable-shared
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'no-pic')
				set -- "$@" --without-pic
				;;
			'maintainer-mode')
				set -- "$@" --enable-maintainer-mode
				;;
			'no-c14n')
				set -- "$@" --without-c14n
				;;
			'no-catalog')
				set -- "$@" --without-catalog
				;;
			'no-debug-module')
				set -- "$@" --without-debug
				;;
			'no-html')
				set -- "$@" --without-html
				;;
			'no-iconv')
				set -- "$@" --without-iconv
				;;
			'no-iso8859x')
				set -- "$@" --without-iso8859x
				;;
			'no-modules')
				set -- "$@" --without-modules
				;;
			'no-output')
				set -- "$@" --without-output
				;;
			'no-pattern')
				set -- "$@" --without-pattern
				;;
			'no-push')
				set -- "$@" --without-push
				;;
			'no-reader')
				set -- "$@" --without-reader
				;;
			'no-regexps')
				set -- "$@" --without-regexps
				;;
			'no-relaxng')
				set -- "$@" --without-relaxng
				;;
			'no-sax1')
				set -- "$@" --without-sax1
				;;
			'no-schemas')
				set -- "$@" --without-schemas
				;;
			'no-threads')
				set -- "$@" --without-threads
				;;
			'no-valid')
				set -- "$@" --without-valid
				;;
			'no-writer')
				set -- "$@" --without-writer
				;;
			'no-xinclude')
				set -- "$@" --without-xinclude
				;;
			'no-xpath')
				set -- "$@" --without-xpath
				;;
			'no-xptr')
				set -- "$@" --without-xptr
				;;
			'docs')
				set -- "$@" --with-docs
				;;
			'history')
				set -- "$@" --with-history
				;;
			'readline')
				set -- "$@" --with-readline
				;;
			'http')
				set -- "$@" --with-http
				;;
			'icu')
				set -- "$@" --with-icu
				;;
			'python')
				set -- "$@" --with-python
				;;
			'schematron')
				set -- "$@" --with-schematron
				;;
			'thread-alloc')
				set -- "$@" --with-thread-alloc
				;;
			'zlib')
				set -- "$@" --with-zlib
				;;
			'minimum')
				set -- "$@" --with-minimum
				;;
			'legacy')
				set -- "$@" --with-legacy
				;;
			'tls')
				set -- "$@" --with-tls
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
