# info.sh

PACKAGE_NAME='lib/libICE'
DESCRIPTION='The Inter-Client Exchange (ICE) protocol is intended to provide a framework for building such protocols, allowing them to make use of common negotiation mechanisms and to be multiplexed over a single transport connection.'

TARGET='libice'
VERSION='1.1.2'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libICE-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libICE-${VERSION}.tar.xz
https://mirror.aarnet.edu.au/slackware/slackware-current/source/x/x11/src/lib/libICE-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules no-selective-werror strict-compilation xmlto fop xsltproc lint docs no-specs largefile no-unix-transport no-tcp-transport no-ipv6 local-transport lint-library year2038'
