# info.sh

PACKAGE_NAME='system/gettext'
DESCRIPTION='Gettext is an internationalization and localization system commonly used for writing multilingual programs on Unix-like computer operating systems.'

TARGET='gettext'
VERSION='1.0'
SOURCES="
https://ftp.gnu.org/gnu/gettext/gettext-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static no-relocatable modula2 go csharp emacs git cvs bzip2 xz libsmack selinux xattr libasprintf year2038 curses no-namespacing openmp acl nls rpath d c++ largefile java silent-rules no-included-regex'
