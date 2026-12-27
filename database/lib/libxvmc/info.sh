# info.sh

PACKAGE_NAME='lib/libXvMC'
DESCRIPTION='X-Video Motion Compensation library.'

VERSION='1.0.15'
SOURCES="
https://xorg.freedesktop.org/releases/individual/lib/libXvMC-${VERSION}.tar.xz
https://mirrors.kernel.org/slackware/slackware64-current/source/x/x11/src/lib/libXvMC-${VERSION}.tar.xz
https://mirror.nju.edu.cn/freebsd-ports/distfiles/xorg/lib/libXvMC-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules strict-compilation no-selective-werror no-malloc0returnsnull lint'
