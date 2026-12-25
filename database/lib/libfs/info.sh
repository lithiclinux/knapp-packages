# info.sh

PACKAGE_NAME='lib/libFS'
DESCRIPTION='libFS is a client library for the X Font Service (XFS) protocol.'

TARGET='libfs'
VERSION='1.0.10'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libFS-${VERSION}.tar.xz
https://mirror.aarnet.edu.au/slackware/slackware-current/source/x/x11/src/lib/libFS-${VERSION}.tar.xz
https://distfiles-origin.macports.org/xorg-libFS/libFS-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static lint no-selective-werror strict-compilation no-malloc0returnsnull no-unix-transport no-tcp-transport no-ipv6 local-transport lint-library silent-rules'
