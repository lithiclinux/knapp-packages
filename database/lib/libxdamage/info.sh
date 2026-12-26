# info.sh

PACKAGE_NAME='lib/libXdamage'
DESCRIPTION='X Damage extension library.'

TARGET='libxdamage'
VERSION='1.1.7'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXdamage-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXdamage-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXdamage-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror'
