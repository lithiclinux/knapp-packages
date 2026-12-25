# info.sh

PACKAGE_NAME='lib/libX11'
DESCRIPTION='libX11 is an X Window System protocol client library written in the C programming language. It contains functions for interacting with an X server.'

TARGET='libx11'
VERSION='1.8.14'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libX11-${VERSION}.tar.xz
https://distfiles.alpinelinux.org/distfiles/v3.25/libX11-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libX11-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static lint perl launchd xsltproc fop xmlto xlocaledir loadable-i18n local-transport no-ipv6 strict-compilation largefile no-selective-werror silent-rules year2038 lint-library no-malloc0returnsnull no-xkb no-xf86bigfont no-xcms no-xlocale no-loadable-xcursor no-unix-transport no-tcp-transport no-specs'
