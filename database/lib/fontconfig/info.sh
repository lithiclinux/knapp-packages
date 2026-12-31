# info.sh

PACKAGE_NAME='lib/fontconfig'
DESCRIPTION='Fontconfig is a library for configuring and customizing font access.'

VERSION='2.18.3'
SOURCES="
https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/${VERSION}/fontconfig-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static no-pic silent-rules no-largefile year2038 nls rpath iconv docs libxml2 docbook no-cache-build'
