# info.sh

PACKAGE_NAME='lib/libXScrnSaver'
DESCRIPTION='libxscrnsaver is the X.Org client library for the X11 Screen Saver extension.'

TARGET='libxscrnsaver'
VERSION='1.2.5'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXScrnSaver-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXScrnSaver-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXScrnSaver-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules no-shared static no-selective-werror strict-compilation no-malloc0returnsnull lint-library lint'
