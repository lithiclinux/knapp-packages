# info.sh

PACKAGE_NAME='system/tzdata'
DESCRIPTION='The Time Zone Database (often called tz or zoneinfo) contains code and data that represent the history of local time for many representative locations worldwide.'

VERSION='2026f'
SOURCES="
https://data.iana.org/time-zones/releases/tzdata${VERSION}.tar.gz
https://data.iana.org/time-zones/releases/tzcode${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='none'
