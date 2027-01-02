# info.sh

PACKAGE_NAME='lib/xkeyboard-config'
DESCRIPTION='X keyboard configuration database.'

VERSION='2.48'
SOURCES="
https://www.x.org/pub/individual/data/xkeyboard-config/xkeyboard-config-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-compat-rules xorg-rules-symlinks nls non-latin-layouts-list'
