# info.sh

PACKAGE_NAME='lib/xcb-util-wm'
DESCRIPTION='XCB EWMH and ICCCM helpers.'

VERSION='0.4.2'
SOURCES="
https://xcb.freedesktop.org/dist/xcb-util-wm-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='silent-rules no-shared static no-pic no-selective-werror strict-compilation devel-docs doxygen'
