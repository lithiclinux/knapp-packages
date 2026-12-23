# info.sh

PACKAGE_NAME='boot/limine'
DESCRIPTION='Limine is a portable boot loader and the reference implementation for the Limine boot protocol. Multiboot2, the older Multiboot1, chainloading, and the Linux boot protocols are also supported.'

TARGET='limine'
VERSION='12.12.0'
SOURCES="
https://github.com/Limine-Bootloader/Limine/releases/download/v${VERSION}/limine-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='all bios bios-cd bios-pxe uefi-ia32 no-uefi-x86-64 uefi-aarch64 uefi-riscv64 uefi-loongarch64 uefi-cd werror'
