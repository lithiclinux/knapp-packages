# info.sh

PACKAGE_NAME='lib/libXres'
DESCRIPTION='X-Resource extension library.'

VERSION='1.2.3'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXres-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXres-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXres-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull'
