# info.sh

PACKAGE_NAME='lib/libinput'
DESCRIPTION='libinput is a library that handles input devices for display servers and other applications.'

VERSION='1.33.0'
SOURCES="
https://gitlab.freedesktop.org/libinput/libinput/-/archive/${VERSION}/libinput-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='libwacom no-mtdev debug-gui install-tests coverity internal-event-debugging autoload-plugins lua-plugins zsh-completion documentation tests manpages'
