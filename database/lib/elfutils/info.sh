# info.sh

PACKAGE_NAME='lib/elfutils'
DESCRIPTION='elfutils is a collection of utilities and libraries to read, create and modify ELF binary files, find and handle DWARF debug data, symbols, thread state and stacktraces for processes and core files on Linux.'

TARGET='elfutils'
VERSION='0.196'
SOURCES="
https://sourceware.org/elfutils/ftp/${VERSION}/elfutils-${VERSION}.tar.bz2
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='libdebuginfod debuginfod biarch libarchive no-zlib bzlib lzma no-zstd stacktrace year2038 no-demangler textrelcheck symbol-versioning nls rpath sanitize-memory largefile debugpred gprof gcov sanitize-undefined sanitize-address helgrind valgrind silent-rules'
