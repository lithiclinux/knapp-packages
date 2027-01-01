. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --disable-largefile --enable-ipv6 --disable-silent-rules --disable-debug --enable-optimize --enable-http --enable-ftp --enable-file --disable-ipfs --disable-ldap --disable-ldaps --disable-rtsp --enable-proxy --disable-dict --disable-telnet --disable-tftp --disable-pop3 --disable-imap --disable-smtp --disable-gopher --disable-mqtt --disable-manual --disable-docs --disable-ca-native --disable-versioned-symbols --disable-aws --with-ssl --with-ca-bundle=/etc/ssl/certs/cacert.pem --with-zlib --with-zstd --with-libpsl --without-brotli --without-libgsasl --without-libssh2 --without-libssh --without-libidn2 --without-nghttp2 --without-ngtcp2 --without-nghttp3 --without-quiche --without-libuv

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
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'no-ipv6')
				set -- "$@" --disable-ipv6
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'no-optimize')
				set -- "$@" --disable-optimize
				;;
			'no-http')
				set -- "$@" --disable-http
				;;
			'no-ftp')
				set -- "$@" --disable-ftp
				;;
			'no-file')
				set -- "$@" --disable-file
				;;
			'ipfs')
				set -- "$@" --enable-ipfs
				;;
			'ldap')
				set -- "$@" --enable-ldap
				;;
			'ldaps')
				set -- "$@" --enable-ldaps
				;;
			'rtsp')
				set -- "$@" --enable-rtsp
				;;
			'no-proxy')
				set -- "$@" --disable-proxy
				;;
			'dict')
				set -- "$@" --enable-dict
				;;
			'telnet')
				set -- "$@" --enable-telnet
				;;
			'tftp')
				set -- "$@" --enable-tftp
				;;
			'pop3')
				set -- "$@" --enable-pop3
				;;
			'imap')
				set -- "$@" --enable-imap
				;;
			'smtp')
				set -- "$@" --enable-smtp
				;;
			'gopher')
				set -- "$@" --enable-gopher
				;;
			'mqtt')
				set -- "$@" --enable-mqtt
				;;
			'manual')
				set -- "$@" --enable-manual
				;;
			'docs')
				set -- "$@" --enable-docs
				;;
			'ca-native')
				set -- "$@" --enable-ca-native
				;;
			'versioned-symbols')
				set -- "$@" --enable-versioned-symbols
				;;
			'aws')
				set -- "$@" --enable-aws
				;;
			'no-zlib')
				set -- "$@" --without-zlib
				;;
			'no-zstd')
				set -- "$@" --without-zstd
				;;
			'no-libpsl')
				set -- "$@" --without-libpsl
				;;
			'brotli')
				set -- "$@" --with-brotli
				;;
			'libgsasl')
				set -- "$@" --with-libgsasl
				;;
			'libssh2')
				set -- "$@" --with-libssh2
				;;
			'libssh')
				set -- "$@" --with-libssh
				;;
			'libidn2')
				set -- "$@" --with-libidn2
				;;
			'nghttp2')
				set -- "$@" --with-nghttp2
				;;
			'ngtcp2')
				set -- "$@" --with-ngtcp2
				;;
			'nghttp3')
				set -- "$@" --with-nghttp3
				;;
			'quiche')
				set -- "$@" --with-quiche
				;;
			'libuv')
				set -- "$@" --with-libuv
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
