# info.sh

PACKAGE_NAME='lib/libXft'
DESCRIPTION='X FreeType interface library.'

TARGET='libxft'
VERSION='2.3.9'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXft-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXft-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXft-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror'
