# info.sh

PACKAGE_NAME='lib/seatd'
DESCRIPTION='Seat management daemon and libseat.'

VERSION='0.9.3'
SOURCES="
https://github.com/kennylevinsen/seatd/archive/${VERSION}/seatd-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-libseat-seatd no-server libseat-builtin examples man-pages logind-elogind logind-systemd'
