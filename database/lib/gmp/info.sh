# info.sh

PACKAGE_NAME='lib/gmp'
DESCRIPTION='GMP is a library for arbitrary precision arithmetic on integers, rationals and floating-point numbers.'

VERSION='6.3.0'
SOURCES="
https://ftp.gnu.org/gnu/gmp/gmp-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static silent-rules maintainer-mode assert cxx profiling no-fat no-assembly no-fft old-fft-full nails no-pic no-readline'
