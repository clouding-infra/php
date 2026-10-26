#!/bin/bash
# inside debian:<codename> (archived release): rebuild focal curl 7.68.0-1ubuntu2.25 for it. $1=debian version (9) $2=variant (stretch)
DV=$1; export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
C=$(. /etc/os-release; echo $VERSION_CODENAME); O=/work/out-$C; rm -rf $O; mkdir -p $O/packages
printf 'deb http://archive.debian.org/debian %s main\ndeb http://archive.debian.org/debian-security %s/updates main\n' $C $C > /etc/apt/sources.list
echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-valid-until
( apt-get update -q && apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt ca-certificates ) > $O/setup.log 2>&1 || exit 10
(
  set -e; cd $O; mkdir b && cd b; cp /work/src/curl_7.68.0.orig.tar.gz .
  dpkg-source -x /work/src/curl_7.68.0-1ubuntu2.25.dsc srcdir; cd srcdir
  /work/variant-$2.sh
  DEBFULLNAME="clouding.io build" DEBEMAIL="soporte@clouding.io" dch -b -v "7.68.0-1ubuntu2.25+debian$DV.1+cldn${CLDN_N:-1}" -D $C "Rebuild of Ubuntu focal curl 7.68.0-1ubuntu2.25 for Debian $DV $C (php-repos.clouding.io): newer libcurl for PHP 8.4/8.5. Drop-in libcurl3 (CURL_OPENSSL_3, OpenSSL 1.0.2, same features as $C's libcurl3, no brotli); debhelper compat 10. Rebuild ${CLDN_N:-1}: maintainer/changelog address soporte@clouding.io."
  mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control
  DEB_BUILD_OPTIONS="nocheck parallel=3" dpkg-buildpackage -us -uc -sa
  cd ..; for f in *.deb *.dsc *.changes *.buildinfo *.tar.*; do [ -e "$f" ] && cp "$f" $O/packages/; done; rm -f $O/packages/*-build-deps_*
) > $O/build.log 2>&1
echo $? > $O/build.exit; rm -rf $O/b
