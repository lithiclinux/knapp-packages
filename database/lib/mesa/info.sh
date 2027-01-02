# info.sh

PACKAGE_NAME='lib/mesa'
DESCRIPTION='Open source OpenGL and Vulkan drivers.'

VERSION='26.1.7'
SOURCES="
https://mesa.freedesktop.org/archive/mesa-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-egl no-gbm no-gles2 no-llvm no-shared-llvm no-zlib no-zstd no-display-info gles1 glvnd valgrind libunwind lmsensors html-docs no-opengl build-tests no-x11 no-wayland no-glx no-expat no-gallium-iris no-gallium-crocus no-gallium-i915 no-gallium-radeonsi no-gallium-r600 no-gallium-r300 no-gallium-nouveau no-gallium-virgl no-gallium-svga no-gallium-llvmpipe gallium-softpipe gallium-zink gallium-d3d12 gallium-asahi gallium-etnaviv gallium-ethosu gallium-freedreno gallium-lima gallium-panfrost gallium-rocket gallium-tegra gallium-v3d gallium-vc4 no-vulkan-intel no-vulkan-intel_hasvk no-vulkan-amd no-vulkan-swrast vulkan-nouveau vulkan-virtio vulkan-broadcom vulkan-freedreno vulkan-panfrost vulkan-imagination vulkan-asahi vulkan-gfxstream'
