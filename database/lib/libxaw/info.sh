# info.sh

PACKAGE_NAME='lib/libXaw'
DESCRIPTION='X Athena Widgets library.'

TARGET='libxaw'
VERSION='1.0.16'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXaw-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXaw-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXaw-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto fop xsltproc no-specs no-const xaw6 no-xaw7 unit-tests'
