# info.sh

PACKAGE_NAME='lib/popt'
DESCRIPTION='The popt library exists essentially for parsing command-line options. It is found superior in many ways when compared to parsing the argv array by hand or using the getopt functions getopt() and getopt_long()'

TARGET='popt'
VERSION='19'
SOURCES="
https://ftp.osuosl.org/pub/rpm/popt/releases/popt-1.x/popt-1.${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='build-gcov nls rpath largefile silent-rules'
