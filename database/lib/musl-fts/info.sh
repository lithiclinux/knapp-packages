# info.sh

PACKAGE_NAME='lib/musl-fts'
DESCRIPTION='Provides fts(3) functions for traversing file hierarchies on musl libc systems.'

VERSION='1.2.7'
SOURCES="
https://github.com/void-linux/musl-fts/archive/refs/tags/v${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared silent-rules static no-pic'
