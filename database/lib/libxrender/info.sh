# info.sh

PACKAGE_NAME='lib/libXrender'
DESCRIPTION='X Rendering Extension client library.'

TARGET='libxrender'
VERSION='0.9.13'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXrender-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXrender-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXrender-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull'
