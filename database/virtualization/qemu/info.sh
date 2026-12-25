# info.sh

PACKAGE_NAME='virtualization/qemu'
DESCRIPTION='QEMU is a generic and open source machine emulator and virtualizer.'

TARGET='qemu'
VERSION='11.2.0'
SOURCES="
https://download.qemu.org/qemu-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='af-xdp alsa no-attr auth-pam blkio bochs bpf brlapi bzip2 canokey no-cap-ng capstone cloop cocoa colo-proxy coreaudio crypto-afalg curl curses dbus-display dmg docs dsound fuse fuse-lseek gcrypt gettext gnutls gtk guest-agent guest-agent-msi hmp hv-balloon hvf iconv igvm jack keyring no-kvm l2tpv3 libcbor libdaxctl libdw libiscsi libkeyutils libnfs libpmem libssh libudev libusb libvduse no-linux-aio linux-io-uring lzfse lzo malloc-trim membarrier modules mpath mshv multiprocess netmap nettle nitro numa nvmm opengl oss pa parallels passt pipewire no-pixman plugins png pvg qatzip qcow1 qed qemu-vnc qga-vss qpl rbd rdma replication rust rutabaga-gfx sdl sdl-image no-seccomp selinux no-slirp slirp-smbd smartcard snappy sndio sparse spice spice-protocol no-stack-protector no-tcg tests no-tools tpm u2f uadk usb-redir valgrind vde vdi vduse-blk-export vfio-user-server vhdx vhost-crypto no-vhost-kernel no-vhost-net no-vhost-user vhost-user-blk-server vhost-vdpa virglrenderer no-virtfs vmdk vmnet no-vnc vnc-jpeg vnc-sasl vpc vte vvfat werror whpx xen xen-pci-passthrough xkbcommon no-zstd no-system user linux-user bsd-user no-pie'
