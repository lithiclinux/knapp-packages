# info.sh

PACKAGE_NAME='lib/libxkbfile'
DESCRIPTION='X keyboard file manipulation library.'

TARGET='libxkbfile'
VERSION='1.2.0'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libxkbfile-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libxkbfile-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libxkbfile-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static'
