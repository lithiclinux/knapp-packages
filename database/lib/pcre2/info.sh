# info.sh

PACKAGE_NAME='lib/pcre2'
DESCRIPTION='PCRE2 is a library for Perl-compatible regular expression matching.'

VERSION='10.49'
SOURCES="
https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${VERSION}/pcre2-${VERSION}.tar.bz2
"

BUILD_ATTRIBUTES='no-shared static silent-rules maintainer-mode no-largefile no-symvers no-pic no-pcre2-8 pcre2-16 pcre2-32 debug jit jit-sealloc no-pcre2grep-jit no-pcre2grep-callout no-pcre2grep-callout-fork rebuild-chartables no-unicode newline-is-cr newline-is-crlf newline-is-anycrlf newline-is-any newline-is-nul bsr-anycrlf never-backslash-C pcre2grep-libz pcre2grep-libbz2 pcre2test-libedit pcre2test-libreadline valgrind coverage werror'
