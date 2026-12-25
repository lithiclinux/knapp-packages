# info.sh

PACKAGE_NAME='lib/libSM'
DESCRIPTION='The X.org core session management library.'

TARGET='libsm'
VERSION='1.2.6'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libSM-${VERSION}.tar.xz
https://mirror.aarnet.edu.au/slackware/slackware-current/source/x/x11/src/lib/libSM-${VERSION}.tar.xz
https://mirrors.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libSM-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-selective-werror strict-compilation docs no-unix-transport no-tcp-transport no-ipv6 local-transport xmlto fop xsltproc libuuid silent-rules no-shared static'
