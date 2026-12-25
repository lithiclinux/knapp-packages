# info.sh

PACKAGE_NAME='lib/libmpg123'
DESCRIPTION='libmpg123 is a fast console MPEG Audio Player and decoder library.'

TARGET='libmpg123'
VERSION='1.34.1'
SOURCES="
https://sourceforge.net/projects/mpg123/files/mpg123/${VERSION}/mpg123-${VERSION}.tar.bz2/download
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-shared static silent-rules audio-alsa audio-tinyalsa audio-dummy audio-jack audio-oss audio-pulse audio-sdl audio-portaudio audio-sndio cpu-generic cpu-generic_nofpu cpu-generic_dither cpu-x86-64 cpu-x86 cpu-avx cpu-sse cpu-i586 cpu-neon64 cpu-aarch64 cpu-neon cpu-arm_fpu cpu-arm_nofpu components programs no-libmpg123 libout123 libout123-modules libsyn123 no-layer1 no-layer2 debug xdebug nagging no-gapless fifo no-id3v2 no-ntom no-downsample no-feeder moreinfo no-messages runtime-tables no-new-huffman no-int-quality no-8bit no-32bit no-real no-equalizer yasm no-ieeefloat no-cases buffer modules largefile feature_report ipv6 network'
