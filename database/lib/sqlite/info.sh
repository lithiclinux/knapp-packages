# info.sh

PACKAGE_NAME='lib/sqlite'
DESCRIPTION='SQLite is a self-contained, serverless SQL database engine.'

VERSION='3.55.0'
SOURCES="
https://sqlite.org/2026/sqlite-autoconf-3550000.tar.gz
"

BUILD_ATTRIBUTES='no-shared static debug rpath no-threadsafe no-load-extension no-math no-json no-carray no-static-shell no-readline memsys3 memsys5 fts3 fts4 fts5 update-limit geopoly rbu rtree session dbpage dbstat column-metadata all editline icu-collations static-cli-shell scanstatus icu soname-legacy'
