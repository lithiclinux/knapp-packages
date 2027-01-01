# info.sh

PACKAGE_NAME='editor/vim'
DESCRIPTION='Vim is a highly configurable text editor built to make creating and changing any kind of text very efficient. It is included as "vi" with most UNIX systems and with Apple OS X.'

VERSION='9.2'
SOURCES="
https://github.com/vim/vim/archive/refs/tags/v${VERSION}.0000.tar.gz
https://ftp.nluug.nl/pub/vim/unix/vim-${VERSION}.tar.gz
https://fossies.org/linux/misc/vim-${VERSION}.0000.tar.gz
"

BUILD_ATTRIBUTES='gui x wayland lua luajit cscope no-multibyte xim fontset year2038 largefile nls acl gpm netbeans channel canberra libsodium selinux smack xattr tlib-ncursesw tlib-ncurses tlib-tinfo tlib-termlib tlib-termcap tlib-curses manpages docs'
