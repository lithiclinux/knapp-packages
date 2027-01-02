# info.sh

PACKAGE_NAME='system/ca-certificates'
DESCRIPTION='Mozilla CA certificate store in PEM format, used to verify TLS connections.'

VERSION='2026-12-03'
SOURCES="
https://curl.se/ca/cacert-${VERSION}.pem
https://curl.se/ca/cacert-${VERSION}.pem.sha256
"

BUILD_ATTRIBUTES='none'
