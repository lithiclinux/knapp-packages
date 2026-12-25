# info.sh

PACKAGE_NAME='lib/libXext'
DESCRIPTION='libXext is the historical libX11-based catchall library for the X11 extensions without their own libraries.'

TARGET='libxext'
VERSION='1.3.7'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXext-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXext-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXext-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static xmlto fop xsltproc lint lint-library strict-compilation silent-rules no-specs no-malloc0returnsnull no-selective-werror'
