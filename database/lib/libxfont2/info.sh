# info.sh

PACKAGE_NAME='lib/libXfont2'
DESCRIPTION='X font rasterisation library.'

TARGET='libxfont2'
VERSION='2.0.10'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXfont2-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXfont2-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXfont2-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto fop bzip2 devel-docs no-freetype no-builtins no-pcfformat no-bdfformat fc no-unix-transport no-tcp-transport no-ipv6 local-transport largefile year2038'
