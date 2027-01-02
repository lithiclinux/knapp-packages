# info.sh

PACKAGE_NAME='lib/libxkbcommon'
DESCRIPTION='Keymap handling library.'

VERSION='1.13.2'
SOURCES="
https://github.com/lfs-book/libxkbcommon/archive/v${VERSION}/libxkbcommon-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-x11 no-wayland no-xkbregistry no-tools docs cool-uris bash-completion'
