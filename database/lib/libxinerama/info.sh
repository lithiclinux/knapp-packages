# info.sh

PACKAGE_NAME='lib/libXinerama'
DESCRIPTION='Xinerama extension library.'

TARGET='libxinerama'
VERSION='1.1.6'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXinerama-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXinerama-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXinerama-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull lint'
