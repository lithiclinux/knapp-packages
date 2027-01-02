# info.sh

PACKAGE_NAME='lib/xwayland'
DESCRIPTION='X server running as a Wayland client.'

VERSION='24.1.13'
SOURCES="
https://www.x.org/pub/individual/xserver/xwayland-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-glamor no-glx no-drm no-dpms no-screensaver no-xres no-xace no-xinerama no-xv no-xdmcp no-xdm-auth-1 no-listen-unix no-listen-local no-dri3 no-ipv6 no-input-thread no-mitshm xvfb secure-rpc xf86bigfont xcsecurity dtrace libunwind listen-tcp systemd-notify xselinux libdecor docs devel-docs docs-pdf xwayland-ei sha1-libmd sha1-libcrypto sha1-libgcrypt'
