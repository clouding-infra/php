#!/bin/bash
# Inside debian/eol:wheezy: rebuild Debian source packages of PHP build dependencies wheezy lacks, as trusty's deps
# (same approach as trusty). Only changes: changelog entry
# +debian7.1+cldn1 (soporte@clouding.io) and debhelper compat <= 9 (wheezy's debhelper 9.20120909).
# usage: build-wheezy-deps.sh <dsc basename...>   output: /work/wheezy-deps/out/<src>/ and copies in /work/deps/wheezy
export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8; W=/work/wheezy-deps; mkdir -p $W/out /work/deps/wheezy
apt-get update -q >/dev/null 2>&1; apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt python3 >/dev/null 2>&1
for dsc in "$@"; do
  n=${dsc%%_*}; O=$W/out/$n; rm -rf $O; mkdir -p $O/build
  (
    set -ex
    # (dpkg 1.16 does not know upstream signature files (.orig.tar.*.asc): unpacked from a .dsc copy without that entry)
    cd $O/build; D=$W/src/$dsc
    if grep -q '\.asc$' $D; then cp $W/src/${n}_*.orig.* . ; rm -f ./*.asc
      sed -e '/\.asc$/d' -e '/^-----BEGIN PGP SIGNED MESSAGE-----$/,/^$/d' -e '/^-----BEGIN PGP SIGNATURE-----$/,$d' $D > ./$dsc
      cp $W/src/$(sed -n 's/.* \(.*\.debian\.tar\..*\)$/\1/p' $D | head -1) .; D=./$dsc; fi
    dpkg-source -x $D src; cd src
    sed -i -E 's/debhelper(-compat)? *\( *>= *[0-9][^)]*\)/debhelper (>= 9)/; s/debhelper-compat \(= [0-9]+\)/debhelper (>= 9)/' debian/control
    # per-package wheezy build-env fixes (documented in the changelog entry below)
    FIXNOTE=""; [ -f /work/wheezy/depfix-$n.sh ] && . /work/wheezy/depfix-$n.sh
    { [ -f debian/compat ] && [ "$(cat debian/compat)" -le 9 ]; } || echo 9 > debian/compat
    grep -n 'debhelper' debian/control; cat debian/compat
    OV=$(dpkg-parsechangelog | sed -n 's/^Version: //p')
    DEBFULLNAME="clouding.io build" DEBEMAIL="soporte@clouding.io" dch -b -v "$OV+debian7.1+cldn1" -D wheezy \
      "Rebuild of Debian $OV for Debian 7 wheezy (also used for Ubuntu 12.04 precise) as a PHP build/runtime dependency (php-repos.clouding.io). Build-env: debhelper compat 9.${FIXNOTE}"
    mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control || true
    dpkg-checkbuilddeps || /work/wheezy/install-bdeps
    DEB_BUILD_OPTIONS="nocheck parallel=4" dpkg-buildpackage -us -uc -sa
    cd ..; cp *.deb *.dsc *.changes *.debian.tar.* *.orig.* $O/; rm -f $O/*-build-deps_*
    cp $O/*.deb /work/deps/wheezy/
  ) > $O/build.log 2>&1
  echo $? > $O/build.exit; [ "$(cat $O/build.exit)" != 0 ] || rm -rf $O/build
  echo "$n exit=$(cat $O/build.exit)"
done
