# info.sh

PACKAGE_NAME='base/curl'
DESCRIPTION='curl is a tool for transferring data from or to a server using URLs.'

TARGET='curl'
VERSION='8.23.0'
SOURCES="
https://curl.se/download/curl-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static largefile no-ipv6 silent-rules debug no-optimize no-http no-ftp no-file ipfs ldap ldaps rtsp no-proxy dict telnet tftp pop3 imap smtp gopher mqtt manual docs ca-native versioned-symbols aws no-zlib no-zstd no-libpsl brotli libgsasl libssh2 libssh libidn2 nghttp2 ngtcp2 nghttp3 quiche libuv'
