# info.sh

PACKAGE_NAME='lib/libxcb'
DESCRIPTION='libxcb is the X protocol C-language binding.'

VERSION='1.17.0'
SOURCES="
https://www.x.org/releases/individual/lib/libxcb-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static no-pic silent-rules no-largefile no-selective-werror strict-compilation devel-docs doxygen no-composite no-damage no-dbe no-dpms no-dri2 no-dri3 no-glx no-present no-randr no-record no-render no-resource no-screensaver no-shape no-shm no-sync no-xfixes no-xfree86-dri no-xinerama no-xinput no-xkb no-xtest no-xv no-xvmc ge xevie xprint selinux serverside-support'
