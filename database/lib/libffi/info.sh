# info.sh

PACKAGE_NAME='lib/libffi'
DESCRIPTION='libffi is a portable foreign function interface library.'

VERSION='3.8.3'
SOURCES="
https://github.com/libffi/libffi/releases/download/v${VERSION}/libffi-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared static no-pic silent-rules maintainer-mode docs debug no-symvers portable-binary pax_emutramp purify-safety no-builddir no-structs no-raw-api no-exec-static-tramp no-multi-os-directory'
