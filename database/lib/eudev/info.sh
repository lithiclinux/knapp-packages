# info.sh

PACKAGE_NAME='lib/eudev'
DESCRIPTION='eudev is a standalone fork of udev, the device manager for the Linux kernel.'

VERSION='3.2.14'
SOURCES="
https://github.com/eudev-project/eudev/releases/download/v${VERSION}/eudev-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-kmod no-hwdb no-programs split-usr rule-generator mtd_probe blkid no-shared static selinux manpages largefile silent-rules no-pic'
