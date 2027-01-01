# info.sh

PACKAGE_NAME='lib/expat'
DESCRIPTION='Expat is a stream-oriented XML parser library written in C.'

VERSION='2.11.0'
SOURCES="
https://github.com/libexpat/libexpat/releases/download/R_$(printf '%s' "$VERSION" | tr . _)/expat-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static no-pic silent-rules maintainer-mode symbol-versioning jobserver cxx-stdlib no-xml-context no-xmlwf examples tests docbook'
