# info.sh

PACKAGE_NAME='lib/libXmu'
DESCRIPTION='X11 miscellaneous utility library.'

TARGET='libxmu'
VERSION='1.3.1'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXmu-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXmu-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXmu-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto fop xsltproc lint glib docs lint-library unit-tests'
