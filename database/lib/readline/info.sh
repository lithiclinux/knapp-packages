# info.sh

PACKAGE_NAME='lib/readline'
DESCRIPTION='GNU Readline is a library that provides line editing and history for interactive programs.'

VERSION='8.3'
SOURCES="
https://ftp.gnu.org/gnu/readline/readline-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared static no-multibyte no-largefile year2038 install-examples no-bracketed-paste-default no-curses no-shared-termcap-library'
