# info.sh

PACKAGE_NAME='system/consolation'
DESCRIPTION='Consolation is a daemon that provide copy-paste and scrolling support to the linux console.'

TARGET='consolation'
VERSION='0.0.10'
SOURCES="
https://salsa.debian.org/consolation-team/consolation/-/archive/consolation-${VERSION}/consolation-consolation-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules'
