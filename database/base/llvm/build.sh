. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- -DCMAKE_C_COMPILER="$CC" -DCMAKE_C_FLAGS="$CFLAGS" -DCMAKE_CXX_COMPILER="$CXX" -DCMAKE_CXX_FLAGS="$CXXFLAGS"

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	cd "$TARGET" || exit 1
	
	# prefix=/usr here is intentional, do not change

	cmake -S llvm -B build -G Ninja \
		"$@" \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX=/usr \
		-DLLVM_ENABLE_PROJECTS='clang;lld' \
		-DLLVM_DEFAULT_TARGET_TRIPLE=x86_64-unknown-linux-musl \
		-DCLANG_DEFAULT_RTLIB=compiler-rt \
		-DCLANG_DEFAULT_UNWINDLIB=libunwind \
		-DCLANG_DEFAULT_LINKER=lld \
		-DLLVM_LIBDIR_SUFFIX=64 \
		-DLLVM_ENABLE_ZLIB=OFF \
		-DLLVM_ENABLE_ZSTD=OFF \
		-DLLVM_USE_LINKER=lld \
		-DLLVM_TARGETS_TO_BUILD=X86 \
		-DPython3_FIND_ABI="ANY;ANY;ANY;ANY" \
		|| exit 1
	cd build || exit 1

	ninja "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	: "${DESTDIR:?install_package: DESTDIR not set}"

	cd "$TARGET/build" || exit 1
	if ! DESTDIR="$DESTDIR" ninja install; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi
	
	ln -sfv clang "$DESTDIR/usr/bin/cc"
	ln -sfv clang "$DESTDIR/usr/bin/gcc"
	ln -sfv clang++ "$DESTDIR/usr/bin/c++"
	ln -sfv clang++ "$DESTDIR/usr/bin/g++"
	ln -sfv clang-cpp "$DESTDIR/usr/bin/cpp"

	ln -sfv llvm-ar "$DESTDIR/usr/bin/ar"
	ln -sfv llvm-nm "$DESTDIR/usr/bin/nm"
	ln -sfv llvm-ranlib "$DESTDIR/usr/bin/ranlib"
	ln -sfv llvm-objdump "$DESTDIR/usr/bin/objdump"
	ln -sfv llvm-objcopy "$DESTDIR/usr/bin/objcopy"
	ln -sfv llvm-strip "$DESTDIR/usr/bin/strip"
	ln -sfv llvm-readelf "$DESTDIR/usr/bin/readelf"
	ln -sfv llvm-size "$DESTDIR/usr/bin/size"
	ln -sfv llvm-strings "$DESTDIR/usr/bin/strings"
	ln -sfv llvm-addr2line "$DESTDIR/usr/bin/addr2line"
	ln -sfv llvm-cxxfilt "$DESTDIR/usr/bin/c++filt"
	ln -sfv ld.lld "$DESTDIR/usr/bin/ld"

	d="$DESTDIR/usr/lib64/clang/${VERSION%%.*}/lib/x86_64-unknown-linux-musl"
	mkdir -p "$d"
	ln -sfv /usr/lib/linux/libclang_rt.builtins-x86_64.a "$d/libclang_rt.builtins.a"
	ln -sfv /usr/lib/linux/clang_rt.crtbegin-x86_64.o "$d/clang_rt.crtbegin.o"
	ln -sfv /usr/lib/linux/clang_rt.crtend-x86_64.o "$d/clang_rt.crtend.o"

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
