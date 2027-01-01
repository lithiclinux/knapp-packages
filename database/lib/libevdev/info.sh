# info.sh

PACKAGE_NAME='lib/libevdev'
DESCRIPTION='libevdev is a wrapper library for evdev devices.'

VERSION='1.13.6'
SOURCES="
https://www.freedesktop.org/software/libevdev/libevdev-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='coverity no-shared static no-pic silent-rules gcov manpages'
