#!/bin/sh

main()
{
	root=$(pwd)

	if [ "$#" -eq 0 ]; then
		printf 'knapp-audit: USAGE: sh knapp-audit.sh lib/libx11 [others...]\n' >&2
		exit 1
	fi

	rm -f audit.log

	for	package in "$@"; do
		# First we get each package 'info.sh' and 'build.sh'

		path="database/$package"
		if [ ! -d "$path" ]; then
			printf "knapp-audit: ERROR: package doesn't exist\n" >&2
			exit 1
		fi

		if [ ! -f "$path/build.sh" ] || [ ! -f "$path/info.sh" ]; then
			printf "knapp-audit: ERROR: 'build.sh' or 'info.sh' don't exist for '%s'\n" "$package" >&2
			exit 1
		fi
		{
			printf '%80s\n' | tr ' ' '='
			printf '%s:\n' "$package"
			printf '%80s\n' | tr ' ' '='
			printf 'build.sh:\n'
			printf '%80s\n' | tr ' ' '='
			cat "$path/build.sh"
			printf '%80s\n' | tr ' ' '='
			printf 'info.sh:\n'
			printf '%80s\n' | tr ' ' '='
			cat "$path/info.sh"
		} >> audit.log

		# Now we download it
		
		tmp_dir="$(mktemp -d)" || exit 1
		trap 'rm -rf "$tmp_dir"' EXIT
		cd "$tmp_dir" || exit 1
	
		unset PACKAGE_NAME
		. "$root/$path/info.sh"
		TARGET="${PACKAGE_NAME##*/}"

		sh "$root/$path/build.sh" fetch_sources > /dev/null || exit 1
		sh "$root/$path/build.sh" prepare_build > /dev/null || exit 1
		cd "$TARGET" || exit 1

		# Checking for building
		if [ ! -f 'configure' ]; then
			if [ -f autogen.sh ]; then
				NOCONFIGURE=1 ./autogen.sh || exit 1
			elif [ -f bootstrap ]; then
				./bootstrap || exit 1
			elif [ -f bootstrap.sh ]; then
				./bootstrap.sh || exit 1
			elif [ -f buildconf ]; then
				./buildconf || exit 1
			elif [ -f configure.ac ] || [ -f configure.in ]; then
				autoreconf -fi || exit 1
			fi
		fi

		if [ -f 'configure' ]; then
			{
				printf '%80s\n' | tr ' ' '='
				printf 'configure:\n'
				printf '%80s\n' | tr ' ' '='
				./configure --help
			} >> "$root/audit.log" || exit 1
		elif [ -f 'Configure' ]; then
			{
				printf '%80s\n' | tr ' ' '='
				printf 'configure:\n'
				printf '%80s\n' | tr ' ' '='
				./Configure --help 2>&1
			} >> "$root/audit.log" || exit 1
		elif [ -f 'meson_options.txt' ]; then
			{
				printf '%80s\n' | tr ' ' '='
				printf 'meson options:\n'
				printf '%80s\n' | tr ' ' '='
				cat meson_options.txt
			} >> "$root/audit.log" || exit 1
		elif [ -f 'meson.options' ]; then
			{
				printf '%80s\n' | tr ' ' '='
				printf 'meson options:\n'
				printf '%80s\n' | tr ' ' '='
				cat meson.options
			} >> "$root/audit.log" || exit 1
		elif [ -f 'CMakeLists.txt' ]; then
			{
				printf '%80s\n' | tr ' ' '='
				printf 'cmake options:\n'
				printf '%80s\n' | tr ' ' '='
				cmake -S . -B build >/dev/null && cmake -LAH -N build
			} >> "$root/audit.log" || exit 1
		elif [ -f 'Makefile' ]; then
			{
				printf '%80s\n' | tr ' ' '='
				printf 'Makefile:\n'
				printf '%80s\n' | tr ' ' '='
				cat Makefile
				if [ -f Make.defaults ]; then
					cat Make.defaults
				fi
			} >> "$root/audit.log" || exit 1
		else
			printf 'knapp-audit: ERROR: unknown build system\n' >&2
		fi

		cd "$root" || exit 1
		rm -rf "$tmp_dir"
		printf "knapp-audit: '%s' done\n" "$package"
	done

	printf 'knapp-audit: audit.log done\n'
}

main "$@"
