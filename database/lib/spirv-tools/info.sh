# info.sh

PACKAGE_NAME='lib/spirv-tools'
DESCRIPTION='SPIR-V processing tools.'

VERSION='1.4.370.0'
SOURCES="
https://github.com/KhronosGroup/SPIRV-Tools/archive/vulkan-sdk-${VERSION}/SPIRV-Tools-vulkan-sdk-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared werror no-executables tests'
