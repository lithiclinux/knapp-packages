# info.sh

PACKAGE_NAME='lib/glslang'
DESCRIPTION='GLSL and HLSL compiler front end.'

VERSION='1.4.370.0'
SOURCES="
https://github.com/KhronosGroup/glslang/archive/vulkan-sdk-${VERSION}/glslang-vulkan-sdk-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared no-hlsl no-optimizer no-binaries tests'
