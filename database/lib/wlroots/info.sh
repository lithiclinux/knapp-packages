# info.sh

PACKAGE_NAME='lib/wlroots'
DESCRIPTION='wlroots is a modular library for building Wayland compositors.'

VERSION='0.20.3'
SOURCES="
https://gitlab.freedesktop.org/wlroots/wlroots/-/releases/${VERSION}/downloads/wlroots-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='xwayland xcb-errors no-gles2 vulkan no-drm no-libinput x11 no-gbm udmabuf no-session color-management libliftoff examples werror'
