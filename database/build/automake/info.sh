# info.sh

PACKAGE_NAME='build/automake'
DESCRIPTION='GNU Automake is a software development tool to automate parts of the compilation process. It eases common compilation problems. For example, it points to needed dependencies.'

VERSION='1.19'
SOURCES="
https://ftpmirror.gnu.org/automake/automake-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/automake/automake-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/automake/automake-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='silent-rules manpages docs'
