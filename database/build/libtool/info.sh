# info.sh

PACKAGE_NAME='build/libtool'
DESCRIPTION='GNU Libtool is a software development tool, part of the GNU build system, consisting of a shell script created to address the software portability problem when compiling shared libraries from source code.'

TARGET='libtool'
VERSION='2.6.2'
SOURCES="
https://ftpmirror.gnu.org/libtool/libtool-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/libtool/libtool-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/libtool/libtool-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules ltdl-install no-shared static'
