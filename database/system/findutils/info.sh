# info.sh

PACKAGE_NAME='system/findutils'
DESCRIPTION='The GNU Find Utilities are the basic directory searching utilities of the GNU operating system.'

VERSION='4.9.0'
SOURCES="
https://ftpmirror.gnu.org/findutils/findutils-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/findutils/findutils-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/findutils/findutils-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='assert selinux silent-rules largefile year2038 nls rpath manpages docs'
