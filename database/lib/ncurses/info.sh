# info.sh

PACKAGE_NAME='lib/ncurses'
DESCRIPTION='Ncurses is a library for writing terminal independent, text based user interfaces.'

VERSION='6.6'
SOURCES="
https://ftp.gnu.org/gnu/ncurses/ncurses-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared static debug profile no-cxx no-cxx-binding no-cxx-shared no-progs manpages tests ada termlib ticlib gpm pcre2 pthread dmalloc rpath no-largefile pc-files termcap sp-funcs term-driver const ext-colors ext-mouse ext-putwin sigwinch reentrant weak-symbols no-widec no-db-install no-ext-funcs'
