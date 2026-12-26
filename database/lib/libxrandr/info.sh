# info.sh

PACKAGE_NAME='lib/libXrandr'
DESCRIPTION='X Resize, Rotate and Reflection extension library.'

TARGET='libxrandr'
VERSION='1.5.5'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXrandr-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXrandr-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXrandr-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull'
