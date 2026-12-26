# info.sh

PACKAGE_NAME='lib/libXt'
DESCRIPTION='X Toolkit Intrinsics library, the base for building widget sets on X11.'

TARGET='libxt'
VERSION='1.3.1'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXt-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXt-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXt-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto fop xsltproc perl glib no-specs no-malloc0returnsnull no-xkb no-const geo-tattler unit-tests'
