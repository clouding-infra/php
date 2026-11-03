#!/bin/bash
# Generate the minimal packaging of a private library php-cldn-<lib> (privlibs/<lib>/): debian/{control,rules,
# copyright,compat,source/format,*.install}, prebuild.sh (soname majors) and stands-for. Run once per library; the
# generated files are then kept (and edited) in this directory.
# usage: gen-privlib.sh <lib> <upstream name> "<distribution source package>" "<license>" "<sonames: lib=major ...>" \
#          <autoconf|autoreconf|cmake> "<configure/cmake arguments>" "<extra Build-Depends>" "<stands-for -dev packages>" \
#          "[programs kept in -dev, e.g. foo-config]" "[extra paths for -dev, relative to the prefix]"
set -e
L=$1; U=$2; SRC=$3; LIC=$4; SON=$5; BS=$6; ARGS=$7; BD=$8; SF=$9; KEEP=${10}; DEVX=${11}
cd "$(dirname "$0")"; mkdir -p $L/debian/source; echo 9 > $L/debian/compat; echo '3.0 (quilt)' > $L/debian/source/format
printf 'Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/\nUpstream-Name: %s\nSource: Debian source package %s\n\nFiles: *\nCopyright: the %s authors\nLicense: %s\n The full copyright and license text of the Debian source package %s applies unchanged.\n\nFiles: debian/*\nCopyright: 2026 clouding.io\nLicense: %s\n' "$U" "$SRC" "$U" "$LIC" "$SRC" "$LIC" > $L/debian/copyright
{ printf '# Sourced by build-privlib.sh before the build (build container only).\nPRENOTE=""\n# (soname majors of the libraries, for the shlibs file)\n'
  first=1; for s in $SON; do n=${s%%=*}; m=${s#*=}; [ $first = 1 ] && echo "SOMAJOR=$m"; first=0; echo "SOMAJOR_$(echo $n | tr -c 'A-Za-z0-9\n' '_')=$m"; done; } > $L/prebuild.sh
echo "$SF" | tr ' ' '\n' > $L/stands-for
case $BS in cmake) BDX=", cmake";; autoreconf) BDX=", dh-autoreconf, libtool";; *) BDX="";; esac
cat > $L/debian/control <<EOF
Source: php-cldn-$L
Section: libs
Priority: optional
Maintainer: clouding.io <soporte@clouding.io>
Build-Depends: debhelper (>= 9), pkg-config$BDX$BD
Standards-Version: 3.9.5
Homepage: https://php-repos.clouding.io/

Package: php-cldn-$L
Architecture: amd64
Depends: \${shlibs:Depends}, \${misc:Depends}
Description: private $U library for the php-repos.clouding.io PHP extensions
 The $U library of the Debian source package $SRC (all its patches)
 installed only under /usr/lib/php-cldn/$L for the PHP extension packages of
 php-repos.clouding.io, which find it through their RPATH. It is not
 registered with the dynamic linker and does not replace the $U library of
 the system.

Package: php-cldn-$L-dev
Architecture: amd64
Depends: php-cldn-$L (= \${binary:Version}), \${misc:Depends}
Description: build files for the private $U library of the php-repos.clouding.io PHP packages
 Headers and pkg-config files for building PHP extensions against
 php-cldn-$L (used only to build those packages).
EOF
: > $L/debian/php-cldn-$L.install; for s in $SON; do echo "usr/lib/php-cldn/$L/lib/${s%%=*}.so.*" >> $L/debian/php-cldn-$L.install; done
{ echo "usr/lib/php-cldn/$L/include"; for s in $SON; do echo "usr/lib/php-cldn/$L/lib/${s%%=*}.so"; done; echo "usr/lib/php-cldn/$L/lib/pkgconfig"
  [ -n "$KEEP" ] && echo "usr/lib/php-cldn/$L/bin"; for x in $DEVX; do echo "usr/lib/php-cldn/$L/$x"; done; } > $L/debian/php-cldn-$L-dev.install
KEEPF=""; for k in $KEEP; do KEEPF="$KEEPF ! -name '$k'"; done
if [ "$BS" = cmake ]; then
  DH="dh \$@ --buildsystem=cmake"
  CONF="dh_auto_configure -- -DCMAKE_INSTALL_PREFIX=\$(P) -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_INSTALL_INCLUDEDIR=include -DCMAKE_INSTALL_BINDIR=bin \\
		-DCMAKE_INSTALL_RPATH=\$(P)/lib -DBUILD_SHARED_LIBS=ON -DBUILD_STATIC_LIBS=OFF $ARGS"
else
  DH="dh \$@ --buildsystem=autoconf"; [ "$BS" = autoreconf ] && DH="dh \$@ --with autoreconf --buildsystem=autoconf"
  CONF="dh_auto_configure -- --prefix=\$(P) --exec-prefix=\$(P) --libdir=\$(P)/lib --includedir=\$(P)/include --bindir=\$(P)/bin --sbindir=\$(P)/sbin \\
		--libexecdir=\$(P)/libexec --datarootdir=\$(P)/share --mandir=\$(P)/share/man --docdir=\$(P)/share/doc --disable-static $ARGS"
fi
cat > $L/debian/rules <<EOF
#!/usr/bin/make -f
# Private $U library under \$(P) (php-repos.clouding.io): the Debian source package $SRC (all its patches),
# shared libraries only (no programs$( [ -n "$KEEP" ] && echo " except $KEEP"), no static libraries, no documentation)
P = /usr/lib/php-cldn/$L
export DEB_LDFLAGS_MAINT_APPEND = -Wl,-rpath,\$(P)/lib
%:
	$DH
override_dh_auto_configure:
	$CONF
override_dh_auto_test:
	@echo "tests not run (built as a private library)"
override_dh_install:
	rm -rf debian/tmp\$(P)/share debian/tmp\$(P)/etc debian/tmp\$(P)/sbin debian/tmp\$(P)/libexec debian/tmp\$(P)/lib/*.la debian/tmp\$(P)/lib/*.a debian/tmp\$(P)/lib/cmake
	if [ -d debian/tmp\$(P)/bin ]; then find debian/tmp\$(P)/bin -type f$KEEPF -delete; find debian/tmp\$(P)/bin -depth -type d -empty -delete; fi
	dh_install --fail-missing
override_dh_makeshlibs:
	dh_makeshlibs -n
EOF
chmod +x $L/debian/rules; echo "generated privlibs/$L"
