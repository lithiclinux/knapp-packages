# info.sh

PACKAGE_NAME='base/rsync'
DESCRIPTION='rsync is an open source utility that provides fast incremental file transfer. rsync is freely available under the GNU General Public License and is currently being maintained by the rsync project.'

VERSION='3.5.2'
SOURCES="
https://download.samba.org/pub/rsync/src/rsync-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='rrsync included-popt included-zlib secluded-args debug profile coverage no-openat2 md2man maintainer-mode roll-simd largefile no-ipv6 locale openssl md5-asm roll-asm xxhash no-zstd lz4 idn iconv-open iconv acl-support xattr-support year2038 manpages'
