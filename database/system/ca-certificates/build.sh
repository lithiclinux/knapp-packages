. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh
set_package_vars

# Overwriting the lib.sh fetch_sources

fetch_sources()
{
	for link in $SOURCES; do
		if ! curl -fL -o "${link##*/}" "$link"; then
			printf 'fetch_sources: ERROR: failed to download %s\n' "$link"
			exit 1
		fi
	done

	printf 'fetch_sources: successfully download %s\n' "$TARGET"
}

# Overwriting the lib.sh prepare_build

prepare_build()
{
	if ! sha256sum -c "cacert-${VERSION}.pem.sha256"; then
		printf "prepare_build: ERROR: checksum mismatch for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	mkdir -p "$TARGET" || exit 1
	cp "cacert-${VERSION}.pem" "$TARGET/cacert.pem" || exit 1
}

build_package()
{
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	: "${DESTDIR:?install_package: DESTDIR not set}"

	if ! mkdir -p "$DESTDIR/etc/ssl/certs" || ! install -m 644 "$TARGET/cacert.pem" "$DESTDIR/etc/ssl/certs/cacert.pem"; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi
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
