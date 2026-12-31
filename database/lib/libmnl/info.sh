# info.sh

PACKAGE_NAME='lib/libmnl'
DESCRIPTION='libmnl is a minimalistic user-space library for Netlink developers.'

VERSION='1.0.5'
SOURCES="
https://www.netfilter.org/projects/libmnl/files/libmnl-${VERSION}.tar.bz2
"

BUILD_ATTRIBUTES='no-shared static silent-rules no-pic doxygen'
