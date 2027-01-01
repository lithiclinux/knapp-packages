# info.sh

PACKAGE_NAME='build/flex'
DESCRIPTION='The Fast Lexical Analyzer - scanner generator for lexing in C and C++'

VERSION='2.7.24'
SOURCES="
https://github.com/westes/flex/releases/download/v${VERSION}/flex-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='libfl rpath nls silent-rules no-shared static manpages docs'
