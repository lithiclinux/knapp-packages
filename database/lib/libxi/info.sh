# info.sh

PACKAGE_NAME='lib/libXi'
DESCRIPTION='X Input extension library.'

TARGET='libxi'
VERSION='1.8.4'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXi-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXi-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXi-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto fop xsltproc asciidoc docs no-specs no-malloc0returnsnull'
