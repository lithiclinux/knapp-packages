# info.sh

PACKAGE_NAME='lib/libXpresent'
DESCRIPTION='X Present extension library.'

VERSION='1.0.2'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXpresent-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXpresent-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXpresent-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror'
