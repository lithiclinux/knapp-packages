. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" CXX="$CXX" CXXFLAGS="$CXXFLAGS" --enable-option-checking=fatal --disable-dependency-tracking --enable-shared --disable-static --disable-silent-rules --with-optimization=0 --disable-components --enable-libmpg123 --enable-layer1 --enable-layer2 --disable-debug --disable-xdebug --disable-nagging --enable-gapless --disable-fifo --enable-id3v2 --enable-ntom --enable-downsample --enable-feeder --disable-moreinfo --enable-messages --disable-runtime-tables --enable-new-huffman --enable-int-quality --enable-8bit --enable-32bit --enable-real --enable-equalizer --disable-yasm --enable-ieeefloat --enable-cases --disable-buffer --disable-modules --disable-largefile --disable-feature_report --disable-ipv6 --disable-network

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	AUDIO=''

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-shared')
				set -- "$@" --disable-shared
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'audio-alsa')
				AUDIO="$AUDIO,alsa"
				;;
			'audio-tinyalsa')
				AUDIO="$AUDIO,tinyalsa"
				;;
			'audio-dummy')
				AUDIO="$AUDIO,dummy"
				;;
			'audio-jack')
				AUDIO="$AUDIO,jack"
				;;
			'audio-oss')
				AUDIO="$AUDIO,oss"
				;;
			'audio-pulse')
				AUDIO="$AUDIO,pulse"
				;;
			'audio-sdl')
				AUDIO="$AUDIO,sdl"
				;;
			'audio-portaudio')
				AUDIO="$AUDIO,portaudio"
				;;
			'audio-sndio')
				AUDIO="$AUDIO,sndio"
				;;
			'cpu-generic')
				set -- "$@" --with-cpu=generic
				;;
			'cpu-generic_nofpu')
				set -- "$@" --with-cpu=generic_nofpu
				;;
			'cpu-generic_dither')
				set -- "$@" --with-cpu=generic_dither
				;;
			'cpu-x86-64')
				set -- "$@" --with-cpu=x86-64
				;;
			'cpu-x86')
				set -- "$@" --with-cpu=x86
				;;
			'cpu-avx')
				set -- "$@" --with-cpu=avx
				;;
			'cpu-sse')
				set -- "$@" --with-cpu=sse
				;;
			'cpu-i586')
				set -- "$@" --with-cpu=i586
				;;
			'cpu-neon64')
				set -- "$@" --with-cpu=neon64
				;;
			'cpu-aarch64')
				set -- "$@" --with-cpu=aarch64
				;;
			'cpu-neon')
				set -- "$@" --with-cpu=neon
				;;
			'cpu-arm_fpu')
				set -- "$@" --with-cpu=arm_fpu
				;;
			'cpu-arm_nofpu')
				set -- "$@" --with-cpu=arm_nofpu
				;;
			'components')
				set -- "$@" --enable-components
				;;
			'programs')
				set -- "$@" --enable-programs
				;;
			'no-libmpg123')
				set -- "$@" --disable-libmpg123
				;;
			'libout123')
				set -- "$@" --enable-libout123
				;;
			'libout123-modules')
				set -- "$@" --enable-libout123-modules
				;;
			'libsyn123')
				set -- "$@" --enable-libsyn123
				;;
			'no-layer1')
				set -- "$@" --disable-layer1
				;;
			'no-layer2')
				set -- "$@" --disable-layer2
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'xdebug')
				set -- "$@" --enable-xdebug
				;;
			'nagging')
				set -- "$@" --enable-nagging
				;;
			'no-gapless')
				set -- "$@" --disable-gapless
				;;
			'fifo')
				set -- "$@" --enable-fifo
				;;
			'no-id3v2')
				set -- "$@" --disable-id3v2
				;;
			'no-ntom')
				set -- "$@" --disable-ntom
				;;
			'no-downsample')
				set -- "$@" --disable-downsample
				;;
			'no-feeder')
				set -- "$@" --disable-feeder
				;;
			'moreinfo')
				set -- "$@" --enable-moreinfo
				;;
			'no-messages')
				set -- "$@" --disable-messages
				;;
			'runtime-tables')
				set -- "$@" --enable-runtime-tables
				;;
			'no-new-huffman')
				set -- "$@" --disable-new-huffman
				;;
			'no-int-quality')
				set -- "$@" --disable-int-quality
				;;
			'no-8bit')
				set -- "$@" --disable-8bit
				;;
			'no-32bit')
				set -- "$@" --disable-32bit
				;;
			'no-real')
				set -- "$@" --disable-real
				;;
			'no-equalizer')
				set -- "$@" --disable-equalizer
				;;
			'yasm')
				set -- "$@" --enable-yasm
				;;
			'no-ieeefloat')
				set -- "$@" --disable-ieeefloat
				;;
			'no-cases')
				set -- "$@" --disable-cases
				;;
			'buffer')
				set -- "$@" --enable-buffer
				;;
			'modules')
				set -- "$@" --enable-modules
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'feature_report')
				set -- "$@" --enable-feature_report
				;;
			'ipv6')
				set -- "$@" --enable-ipv6
				;;
			'network')
				set -- "$@" --enable-network
				;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	[ -n "$AUDIO" ] && set -- "$@" --with-audio="${AUDIO#,}"

	cd "$TARGET" || exit 1
	./configure "$@" || exit 1
	make "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

case "$1" in
	'fetch_sources'|'prepare_build'|'build_package'|'install_package')
		"$1"
		;;
	*)
		printf 'build.sh: ERROR: unknown function\n'
		exit 1
		;;
esac
