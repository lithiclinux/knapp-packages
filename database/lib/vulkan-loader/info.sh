# info.sh

PACKAGE_NAME='lib/vulkan-loader'
DESCRIPTION='Vulkan ICD loader.'

VERSION='1.4.370.0'
SOURCES="
https://github.com/KhronosGroup/Vulkan-Loader/archive/refs/tags/vulkan-sdk-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-wayland no-xcb xlib xrandr tests werror'
