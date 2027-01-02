# info.sh

PACKAGE_NAME='lib/spirv-llvm-translator'
DESCRIPTION='LLVM IR and SPIR-V translator.'

VERSION='23.1.4'
SOURCES="
https://github.com/KhronosGroup/SPIRV-LLVM-Translator/archive/v${VERSION}/SPIRV-LLVM-Translator-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-shared tests'
