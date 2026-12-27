# info.sh

PACKAGE_NAME='lib/musl-obstack'
DESCRIPTION='Provides GNU obstack functions and macros for musl libc.'

VERSION='1.2.3'
SOURCES="
https://github.com/void-linux/musl-obstack/archive/refs/tags/v${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared silent-rules static'
