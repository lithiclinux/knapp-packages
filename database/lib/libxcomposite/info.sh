# info.sh

PACKAGE_NAME='lib/libXcomposite'
DESCRIPTION='X Composite extension library.'

TARGET='libxcomposite'
VERSION='0.4.7'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXcomposite-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXcomposite-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXcomposite-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror xmlto'
