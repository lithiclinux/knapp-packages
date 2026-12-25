# info.sh

PACKAGE_NAME='lib/openssl'
DESCRIPTION='The OpenSSL software library is a robust, commercial-grade, full-featured toolkit for general-purpose cryptography and secure communication. It is developed under the OpenSSL Mission with support from the OpenSSL Foundation and OpenSSL Corporation.'

TARGET='openssl'
VERSION='4.1.1'
SOURCES="
https://github.com/openssl/openssl/releases/download/openssl-${VERSION}/openssl-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared no-apps no-asm no-threads no-thread-pool no-default-thread-pool no-sock no-async no-autoload-config no-quic no-ech no-dtls no-ocsp no-ct no-cms no-des no-camellia no-ml-kem no-ml-dsa no-slh-dsa no-http no-secure-memory no-argon2 no-psk tls1 tls1_1 dtls1 rc4 idea seed weak-ssl-ciphers legacy srp ec2m comp aria sm2 sm3 sm4 gost cmp fips ktls sctp tfo rdrand tests acvp-tests allocfail-tests asan msan crypto-mdebug trace ssl-trace buildtest-c++ bulk docs demos h3demo brotli brotli-dynamic zlib zlib-dynamic zstd zstd-dynamic'
