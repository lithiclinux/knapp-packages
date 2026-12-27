# info.sh

PACKAGE_NAME='system/pkgconf'
DESCRIPTION='pkg-config is a software development tool that queries information about libraries from a local, file-based database for the purpose of building a codebase that depends on them.'

VERSION='3.0.11'
SOURCES="
https://github.com/pkgconf/pkgconf/releases/download/pkgconf-${VERSION}/pkgconf-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules year2038 largefile'
