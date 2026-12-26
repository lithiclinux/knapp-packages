# info.sh

PACKAGE_NAME='lib/libXxf86dga'
DESCRIPTION='XFree86 Direct Graphics Access extension library.'

TARGET='libxxf86dga'
VERSION='1.1.7'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXxf86dga-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXxf86dga-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXxf86dga-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull'
