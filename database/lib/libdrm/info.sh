# info.sh

PACKAGE_NAME='lib/libdrm'
DESCRIPTION='Userspace library for the kernel DRM interface.'

VERSION='2.4.134'
SOURCES="
https://dri.freedesktop.org/libdrm/libdrm-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-intel no-radeon no-amdgpu no-nouveau vmwgfx omap exynos freedreno tegra vc4 etnaviv cairo-tests man-pages valgrind no-udev freedreno-kgsl install-test-programs tests'
