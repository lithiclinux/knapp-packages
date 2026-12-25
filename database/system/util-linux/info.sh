# info.sh

PACKAGE_NAME='system/util-linux'
DESCRIPTION='util-linux is a package of utilities distributed by the Linux Kernel Organization for use in a Linux operating system.'

TARGET='util-linux'
VERSION='2.42'
SOURCES="
https://www.kernel.org/pub/linux/utils/util-linux/v${VERSION}/util-linux-${VERSION}.4.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static no-symvers gtk-doc no-largefile no-assert nls rpath asciidoc poman no-tls no-widechar no-libuuid libuuid-force-uuidd liblastlog2 pam-lastlog2 no-libblkid no-libmount no-libmount-mountfd-support no-libmount-udev-support no-libsmartcols no-libfdisk no-fdisks no-mount no-losetup zramctl no-fsck partx uuidd uuidgen blkid wipefs mountpoint fallocate unshare nsenter setpriv hardlink eject no-agetty no-plymouth_support cramfs bfs minix fdformat hwclock no-hwclock-cmos no-hwclock-gplv3 no-mkfs fstrim no-swapon no-lsblk lscpu lsfd lslogins wdctl cal logger whereis pipesz waitpid enosys switch_root pivot_root lsmem chmem ipcmk ipcrm ipcs irqtop lsirq lsns rfkill no-dmesg exch scriptutils bits hexdump tunelp kill getino last utmpdump line mesg raw rename vipw newgrp no-chfn-chsh-password chfn-chsh no-chsh-only-listed login login-chown-vcs login-stat-mail login-lastlog nologin sulogin su runuser ul more pg setterm schedutils wall write copyfilerange bash-completion pylibmount no-pg-bell no-colors-default no-year2038 no-makeinstall-chown no-makeinstall-setuid no-makeinstall-tty-setgid no-use-tty-group sulogin-emergency-mount cryptsetup no-python smack no-econf no-util selinux audit no-udev no-ncursesw ncurses slang no-tinfo no-readline utempter no-cap-ng no-libz no-libmagic no-user no-btrfs no-systemd'
