# info.sh

PACKAGE_NAME='lib/xcb-util-errors'
DESCRIPTION='XCB utility library that gives human readable names to X11 errors.'

VERSION='1.0.1'
SOURCES="
https://xorg.freedesktop.org/archive/individual/lib/xcb-util-errors-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror devel-docs doxygen no-pic'
