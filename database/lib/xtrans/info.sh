# info.sh

PACKAGE_NAME='lib/xtrans'
DESCRIPTION='xtrans is a library of code that is shared among various X packages to handle network protocol transport in a modular fashion, allowing a single place to add new transport types.'

TARGET='xtrans'
VERSION='1.6.0'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/xtrans-${VERSION}.tar.xz
https://mirrors.mit.edu/gentoo-distfiles/distfiles/07/xtrans-${VERSION}.tar.xz
https://mirrors.huaweicloud.com/gentoo/distfiles/07/xtrans-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='xmlto fop xsltproc strict-compilation docs silent-rules no-selective-werror'
