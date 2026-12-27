# knapp-packages

## Description

Official packages for knapp-manager.

## Overview

Each package is in its own category, having two scripts:

`info.sh`: contains package metadata, such as it description, name, extraction directory, version, sources and build attributes.

`build.sh`: sources `/usr/lib/knapp/lib.sh` (made available by [knapp-manager](https://github.com/lithiclinux/knapp-manager)) and handles the build process through five functions:

- `reset_logs`: handler responsible for clean the package logs when something fails.
- `fetch_sources`: responsible by fetching the package sources, made available by the package `info.sh`.
- `prepare_build`: creates the work directory and extract the tarball.
- `build_package`: configures the package using its build system and the build attributes given by the user and starts compiling and records the package log.
- `install_package`: install the package into a `DESTDIR`, so knapp can use rsync to install it on the real `/`.

## Installing

As root:

```sh
./install.sh
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

This project is under GNU GPL v3. See [LICENSE](LICENSE).
