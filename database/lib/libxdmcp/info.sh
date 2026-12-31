# info.sh

PACKAGE_NAME='lib/libxdmcp'
DESCRIPTION='libXdmcp is the X Display Manager Control Protocol library.'

VERSION='1.1.5'
SOURCES="
https://www.x.org/releases/individual/lib/libXdmcp-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static no-pic silent-rules no-selective-werror strict-compilation lint lint-library docs unit-tests xmlto fop xsltproc'
