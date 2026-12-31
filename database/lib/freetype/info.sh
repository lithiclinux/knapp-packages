# info.sh

PACKAGE_NAME='lib/freetype'
DESCRIPTION='FreeType is a library to render fonts.'

VERSION='2.14.3'
SOURCES="
https://download.savannah.gnu.org/releases/freetype/freetype-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static no-pic no-largefile year2038 no-mmap freetype-config no-zlib bzip2 brotli png harfbuzz librsvg'
