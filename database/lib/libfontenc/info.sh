# info.sh

PACKAGE_NAME='lib/libfontenc'
DESCRIPTION='X font encoding library.'

TARGET='libfontenc'
VERSION='1.1.10'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libfontenc-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libfontenc-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libfontenc-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror largefile year2038 lint'
