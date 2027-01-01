. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	# Keep relocatable disabled (enabling it breaks the build, progreloc.c doesn't compiles)
	# Do not add option checking also, sub-configures reject options meant for others sub directories
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --without-emacs --without-git --without-cvs --without-bzip2 --without-xz --without-libsmack --without-selinux --disable-xattr --disable-libasprintf --disable-year2038 --disable-curses --enable-namespacing --disable-openmp --disable-acl --disable-nls --disable-rpath --disable-d --disable-c++ --disable-largefile --disable-java --disable-silent-rules --with-included-regex --disable-dependency-tracking --enable-shared --disable-static --disable-relocatable --disable-modula2 --disable-go --disable-csharp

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
			'modula2')
				set -- "$@" --enable-modula2
				;;
			'go')
				set -- "$@" --enable-go
				;;
			'csharp')
				set -- "$@" --enable-csharp
				;;
			'emacs')
				set -- "$@" --with-emacs
				;;
			'git')
				set -- "$@" --with-git
				;;
			'cvs')
				set -- "$@" --with-cvs
				;;
			'bzip2')
				set -- "$@" --with-bzip2
				;;
			'xz')
				set -- "$@" --with-xz
				;;
			'libsmack')
				set -- "$@" --with-libsmack
				;;
			'selinux')
				set -- "$@" --with-selinux
				;;
			'xattr')
				set -- "$@" --enable-xattr
				;;
			'libasprintf')
				set -- "$@" --enable-libasprintf
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'curses')
				set -- "$@" --enable-curses
				;;
			'no-namespacing')
				set -- "$@" --disable-namespacing
				;;
			'openmp')
				set -- "$@" --enable-openmp
				;;
			'acl')
				set -- "$@" --enable-acl
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'd')
				set -- "$@" --enable-d
				;;
			'c++')
				set -- "$@" --enable-c++
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'java')
				set -- "$@" --enable-java
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'no-included-regex')
				set -- "$@" --without-included-regex
				;;
			'manpages')
				;;
			'docs')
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

	if ! grep -qw docs "$BUILD_LOGS/build_attributes"; then
		rm -rf "$DESTDIR$PREFIX/share/doc" "$DESTDIR$PREFIX/share/info"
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
