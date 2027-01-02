# info.sh

PACKAGE_NAME='lib/wayland'
DESCRIPTION='Wayland protocol libraries and scanner.'

VERSION='1.26.0'
SOURCES="
https://gitlab.freedesktop.org/wayland/wayland/-/releases/${VERSION}/downloads/wayland-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-libraries no-scanner tests documentation docbook-validation dtd-validation'
