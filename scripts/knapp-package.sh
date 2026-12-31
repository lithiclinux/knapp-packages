#!/bin/sh

main()
{
	root=$(pwd)
	log="new-package-$(date '+%s').log"

	if [ ! "$#" -eq 2 ]; then
		printf 'knapp-package: USAGE: sh knapp-package.sh directory-name link\n' >&2
		exit 1
	fi

	rm -f "$log"

	{
		printf '%80s\n' | tr ' ' '='
		printf '%s\n' "$1"
		printf '%80s\n' | tr ' ' '='
	} >> "$log"

	# Download it
	
	tmp_dir="$(mktemp -d)" || exit 1
	trap 'rm -rf "$tmp_dir"' EXIT
	cd "$tmp_dir" || exit 1
	
	curl -fL "$2" -o tarball || exit 1
	tar -xf tarball || exit 1
	cd "$1" || exit 1
	
	# Directory structure

	{
		printf '%80s\n' | tr ' ' '='
		printf 'directory structure\n'
		printf '%80s\n' | tr ' ' '='
		ls
	} >> "$root/$log"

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
		} >> "$root/$log" || exit 1
	elif [ -f 'Configure' ]; then
		{
			printf '%80s\n' | tr ' ' '='
			printf 'configure:\n'
			printf '%80s\n' | tr ' ' '='
			./Configure --help 2>&1
		} >> "$root/$log" || exit 1
	elif [ -f 'meson_options.txt' ]; then
		{
			printf '%80s\n' | tr ' ' '='
			printf 'meson options:\n'
			printf '%80s\n' | tr ' ' '='
			cat meson_options.txt
		} >> "$root/$log" || exit 1
	elif [ -f 'meson.options' ]; then
		{
			printf '%80s\n' | tr ' ' '='
			printf 'meson options:\n'
			printf '%80s\n' | tr ' ' '='
			cat meson.options
		} >> "$root/$log" || exit 1
	elif [ -f 'CMakeLists.txt' ]; then
		{
			printf '%80s\n' | tr ' ' '='
			printf 'cmake options:\n'
			printf '%80s\n' | tr ' ' '='
			cmake -S . -B build >/dev/null && cmake -LAH -N build
		} >> "$root/$log" || exit 1
	elif [ -f 'Makefile' ]; then
		{
			printf '%80s\n' | tr ' ' '='
			printf 'Makefile:\n'
			printf '%80s\n' | tr ' ' '='
			cat Makefile
			if [ -f Make.defaults ]; then
				cat Make.defaults
			fi
		} >> "$root/$log" || exit 1	
	else
		printf 'knapp-package: ERROR: unknown build system\n' >&2
	fi

	cd "$root" || exit 1

	printf 'knapp-package: %s done\n' "$log"
}

main "$@"
