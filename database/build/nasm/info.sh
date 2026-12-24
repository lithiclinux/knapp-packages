# info.sh

PACKAGE_NAME='build/nasm'
DESCRIPTION='The Netwide Assembler (NASM) is an assembler for the x86 CPU architecture portable to nearly every modern platform, and with code generation for many platforms old and new.'

TARGET='nasm'
VERSION='3.02'
SOURCES="
https://www.nasm.us/pub/nasm/releasebuilds/${VERSION}/nasm-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='gdb debug profiling largefile panic-abort pdf-compression no-gc lto sanitizer pedantic werror suggestions year2038'
