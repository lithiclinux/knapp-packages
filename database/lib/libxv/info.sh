# info.sh

PACKAGE_NAME='lib/libXv'
DESCRIPTION='X video extension library.'

TARGET='libxv'
VERSION='1.0.13'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXv-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXv-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXv-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull lint lint-library'
