# info.sh

PACKAGE_NAME='lib/efivar'
DESCRIPTION='efivar is a suite of tools and libraries to work with EFI variables.'

TARGET='efivar'
VERSION='39'
SOURCES="
https://github.com/rhboot/efivar/archive/refs/tags/${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='man-docs'
