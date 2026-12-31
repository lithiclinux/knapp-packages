# info.sh

PACKAGE_NAME='lib/pixman'
DESCRIPTION='Pixman is a low-level software library for pixel manipulation.'

VERSION='0.46.4'
SOURCES="
https://www.x.org/releases/individual/lib/pixman-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-mmx no-sse2 no-ssse3 no-vmx no-loongson-mmi no-arm-simd no-neon no-a64-neon no-mips-dspr2 no-rvv no-gnu-inline-asm no-tls openmp timers gnuplot gtk libpng tests demos'
