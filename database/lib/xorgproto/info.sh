# info.sh

PACKAGE_NAME='lib/xorgproto'
DESCRIPTION='X.Org protocol headers.'

VERSION='2026.1'
SOURCES="
https://www.x.org/releases/individual/proto/xorgproto-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='silent-rules no-specs strict-compilation no-selective-werror legacy xmlto fop xsltproc'
