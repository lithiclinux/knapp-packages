# info.sh

PACKAGE_NAME='lib/glib'
DESCRIPTION='GLib is a general-purpose utility library used by GNOME and many other projects.'

VERSION='2.90.2'
SOURCES="
https://download.gnome.org/sources/glib/${VERSION%.*}/glib-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='selinux libmount man-pages dtrace systemtap sysprof documentation nls glib-debug libelf multiarch introspection tests installed-tests no-xattr no-bsymbolic-functions no-glib-assert no-glib-checks'
