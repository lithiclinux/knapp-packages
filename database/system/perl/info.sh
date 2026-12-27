# info.sh

PACKAGE_NAME='system/perl'
DESCRIPTION='Perl is a highly capable, feature-rich programming language with over 38 years of development.'

VERSION='5.44.0'
SOURCES="
https://www.cpan.org/src/5.0/perl-${VERSION}.tar.gz
"

BUILD_ATTRIBUTES='no-threads no-shared quiet manpages'
