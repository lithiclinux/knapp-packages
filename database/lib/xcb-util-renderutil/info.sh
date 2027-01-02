# info.sh

PACKAGE_NAME='lib/xcb-util-renderutil'
DESCRIPTION='XCB Render helpers.'

VERSION='0.3.10'
SOURCES="
https://xcb.freedesktop.org/dist/xcb-util-renderutil-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='silent-rules no-shared static no-pic no-selective-werror strict-compilation devel-docs doxygen'
