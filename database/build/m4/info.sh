# info.sh

PACKAGE_NAME='build/m4'
DESCRIPTION='GNU M4 is an implementation of the traditional Unix macro processor. It is mostly SVR4 compatible although it has some extensions (for example, handling more than 9 positional parameters to macros). GNU M4 also has built-in functions for including files, running shell commands, doing arithmetic, etc.'

TARGET='m4'
VERSION='1.4.21'
SOURCES="
https://ftpmirror.gnu.org/m4/m4-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/m4/m4-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/m4/m4-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='dmalloc libsigsegv assert rpath changeword nls year2038 c++ largefile silent-rules'
