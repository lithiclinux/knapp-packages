# info.sh

PACKAGE_NAME='boot/efibootmgr'
DESCRIPTION='efibootmgr is a userspace application to modify the Intel Extensible Firmware Interface (EFI) Boot Manager.'

TARGET='efibootmgr'
VERSION='18'
SOURCES="
https://github.com/rhboot/efibootmgr/archive/refs/tags/${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
