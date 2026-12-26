# info.sh

PACKAGE_NAME='lib/libXfixes'
DESCRIPTION='X Fixes extension library.'

TARGET='libxfixes'
VERSION='6.0.2'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXfixes-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXfixes-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXfixes-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror'
