# info.sh

PACKAGE_NAME='lib/p11-kit'
DESCRIPTION='Provides a way to load and enumerate PKCS#11 modules. Provides a standard configuration setup for installing PKCS#11 modules in such a way that they are discoverable.'

VERSION='0.26.6'
SOURCES="
https://github.com/p11-glue/p11-kit/releases/download/${VERSION}/p11-kit-${VERSION}.tar.xz
"

BUILD_ATTRIBUTES='no-shared static debug silent-rules nls rpath env-override-paths strict doc doc-html doc-pdf coverage no-libtasn1 libffi bash-completion no-trust-module systemd'
