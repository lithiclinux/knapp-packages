# info.sh

PACKAGE_NAME='lib/libxshmfence'
DESCRIPTION='Shared memory fence synchronization library.'

TARGET='libxshmfence'
VERSION='1.3.3'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libxshmfence-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libxshmfence-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libxshmfence-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror lint no-futex no-visibility largefile year2038'
