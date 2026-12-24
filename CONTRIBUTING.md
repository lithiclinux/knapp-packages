# Contributing

First of all, thank you for considering contributing to this project!

## Getting started

Before contributing:

- Read [README.md](README.md).
- Check [AI-POLICY.md](AI-POLICY.md) for how to use AI properly when contributing.

## Package convention

All build attributes must follow the rules defined in [BUILD-ATTRIBUTES.md](BUILD-ATTRIBUTES.md).

If a build attribute isn't listed in `BUILD-ATTRIBUTES.md`, define it following the existing naming and flag conventions. Consistency between packages must be maintained.

Every `case` entry in `build.sh` must be written across multiple lines, with the pattern, each command and `;;` on their own lines. One-line entries are not allowed.

P.S. Maintainers may revise an attribute whenever they consider it inappropriate. Such changes must also preserve consistency between existing packages.
