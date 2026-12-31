# info.sh

PACKAGE_NAME='lib/libxau'
DESCRIPTION='libXau is the X11 authorization protocol library.'

VERSION='1.0.12'
SOURCES="
https://www.x.org/releases/individual/lib/libXau-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static no-pic silent-rules no-largefile year2038 no-xthreads no-selective-werror strict-compilation lint lint-library'
