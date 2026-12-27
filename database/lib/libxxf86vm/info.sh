# info.sh

PACKAGE_NAME='lib/libXxf86vm'
DESCRIPTION='XFree86 VidMode extension library.'

VERSION='1.1.7'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXxf86vm-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXxf86vm-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXxf86vm-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull'
