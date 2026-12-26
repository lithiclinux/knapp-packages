# info.sh

PACKAGE_NAME='lib/libpciaccess'
DESCRIPTION='Generic PCI access library.'

TARGET='libpciaccess'
VERSION='0.19.1'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libpciaccess-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libpciaccess-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libpciaccess-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-zlib linux-rom-fallback install-scanpci no-shared static'
