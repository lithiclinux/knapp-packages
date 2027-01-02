# info.sh

PACKAGE_NAME='lib/libxml2'
DESCRIPTION='XML parsing library.'

VERSION='2.15.4'
SOURCES="
https://download.gnome.org/sources/libxml2/2.15/libxml2-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='silent-rules no-shared static no-pic maintainer-mode no-c14n no-catalog no-debug-module no-html no-iconv no-iso8859x no-modules no-output no-pattern no-push no-reader no-regexps no-relaxng no-sax1 no-schemas no-threads no-valid no-writer no-xinclude no-xpath no-xptr docs history readline http icu python schematron thread-alloc zlib minimum legacy tls'
