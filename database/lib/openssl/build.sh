. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" --libdir=lib CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" enable-shared enable-apps enable-asm enable-threads enable-thread-pool enable-default-thread-pool enable-sock enable-async enable-autoload-config enable-quic enable-ech enable-dtls enable-ocsp enable-ct enable-cms enable-des enable-camellia enable-ml-kem enable-ml-dsa enable-slh-dsa enable-http enable-secure-memory enable-argon2 enable-psk no-tls1 no-tls1_1 no-dtls1 no-rc4 no-idea no-seed no-weak-ssl-ciphers no-legacy no-srp no-ec2m no-comp no-aria no-sm2 no-sm3 no-sm4 no-cmp no-gost no-rdrand no-fips no-ktls no-sctp no-tfo no-tests no-acvp-tests no-allocfail-tests no-asan no-msan no-crypto-mdebug no-trace no-ssl-trace no-buildtest-c++ no-bulk no-docs no-demos no-h3demo no-brotli no-brotli-dynamic no-zlib no-zlib-dynamic no-zstd no-zstd-dynamic
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-shared')
				set -- "$@" no-shared
				;;
			'no-apps')
				set -- "$@" no-apps
				;;
			'no-asm')
				set -- "$@" no-asm
				;;
			'no-threads')
				set -- "$@" no-threads
				;;
			'no-thread-pool')
				set -- "$@" no-thread-pool
				;;
			'no-default-thread-pool')
				set -- "$@" no-default-thread-pool
				;;
			'no-sock')
				set -- "$@" no-sock
				;;
			'no-async')
				set -- "$@" no-async
				;;
			'no-autoload-config')
				set -- "$@" no-autoload-config
				;;
			'no-quic')
				set -- "$@" no-quic
				;;
			'no-ech')
				set -- "$@" no-ech
				;;
			'no-dtls')
				set -- "$@" no-dtls
				;;
			'no-ocsp')
				set -- "$@" no-ocsp
				;;
			'no-ct')
				set -- "$@" no-ct
				;;
			'no-cms')
				set -- "$@" no-cms
				;;
			'no-des')
				set -- "$@" no-des
				;;
			'no-camellia')
				set -- "$@" no-camellia
				;;
			'no-ml-kem')
				set -- "$@" no-ml-kem
				;;
			'no-ml-dsa')
				set -- "$@" no-ml-dsa
				;;
			'no-slh-dsa')
				set -- "$@" no-slh-dsa
				;;
			'no-http')
				set -- "$@" no-http
				;;
			'no-secure-memory')
				set -- "$@" no-secure-memory
				;;
			'no-argon2')
				set -- "$@" no-argon2
				;;
			'no-psk')
				set -- "$@" no-psk
				;;
			'tls1')
				set -- "$@" enable-tls1
				;;
			'tls1_1')
				set -- "$@" enable-tls1_1
				;;
			'dtls1')
				set -- "$@" enable-dtls1
				;;
			'rc4')
				set -- "$@" enable-rc4
				;;
			'idea')
				set -- "$@" enable-idea
				;;
			'seed')
				set -- "$@" enable-seed
				;;
			'weak-ssl-ciphers')
				set -- "$@" enable-weak-ssl-ciphers
				;;
			'legacy')
				set -- "$@" enable-legacy
				;;
			'srp')
				set -- "$@" enable-srp
				;;
			'ec2m')
				set -- "$@" enable-ec2m
				;;
			'comp')
				set -- "$@" enable-comp
				;;
			'aria')
				set -- "$@" enable-aria
				;;
			'sm2')
				set -- "$@" enable-sm2
				;;
			'sm3')
				set -- "$@" enable-sm3
				;;
			'sm4')
				set -- "$@" enable-sm4
				;;
			'gost')
				set -- "$@" enable-gost
				;;
			'cmp')
				set -- "$@" enable-cmp
				;;
			'fips')
				set -- "$@" enable-fips
				;;
			'ktls')
				set -- "$@" enable-ktls
				;;
			'sctp')
				set -- "$@" enable-sctp
				;;
			'tfo')
				set -- "$@" enable-tfo
				;;
			'rdrand')
				set -- "$@" enable-rdrand
				;;
			'tests')
				set -- "$@" enable-tests
				;;
			'acvp-tests')
				set -- "$@" enable-acvp-tests
				;;
			'allocfail-tests')
				set -- "$@" enable-allocfail-tests
				;;
			'asan')
				set -- "$@" enable-asan
				;;
			'msan')
				set -- "$@" enable-msan
				;;
			'crypto-mdebug')
				set -- "$@" enable-crypto-mdebug
				;;
			'trace')
				set -- "$@" enable-trace
				;;
			'ssl-trace')
				set -- "$@" enable-ssl-trace
				;;
			'buildtest-c++')
				set -- "$@" enable-buildtest-c++
				;;
			'bulk')
				set -- "$@" enable-bulk
				;;
			'docs')
				set -- "$@" enable-docs
				;;
			'demos')
				set -- "$@" enable-demos
				;;
			'h3demo')
				set -- "$@" enable-h3demo
				;;
			'brotli')
				set -- "$@" enable-brotli
				;;
			'brotli-dynamic')
				set -- "$@" enable-brotli-dynamic
				;;
			'zlib')
				set -- "$@" enable-zlib
				;;
			'zlib-dynamic')
				set -- "$@" enable-zlib-dynamic
				;;
			'zstd')
				set -- "$@" enable-zstd
				;;
			'zstd-dynamic')
				set -- "$@" enable-zstd-dynamic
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
	./Configure "$@" || exit 1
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
