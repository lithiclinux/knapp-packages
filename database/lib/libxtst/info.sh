# info.sh

PACKAGE_NAME='lib/libXtst'
DESCRIPTION='X Test and Record extension library.'

TARGET='libxtst'
VERSION='1.2.6'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXtst-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXtst-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXtst-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto fop xsltproc lint no-specs lint-library'
