#!/bin/bash
# inside ubuntu:26.04: rebuild Ubuntu noble's pcre3 (PCRE 8.x, dropped from 26.04) for PHP 5.6-7.2 build/runtime deps
export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8; O=/work/out/resolute/pcre3; rm -rf $O; mkdir -p $O/packages
(
  set -e; apt-get update -q; apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev python3
  cd /tmp; dpkg-source -x /work/static-src/dl-pcre3/pcre3_*.dsc s; cd s
  # build-env (documented): 26.04 has merged /usr, so keep libpcre.so.3 in /usr/lib/<triplet> instead of moving it
  # to /lib (dpkg-shlibdeps cannot map the /lib copy to its package on merged-/usr systems)
  python3 - <<'PY'
p = 'debian/rules'; s = open(p).read()
drop = ['\t# Move actual library to /lib\n',
        '\tmkdir -p debian/libpcre3/lib/$(DEB_HOST_MULTIARCH)\n',
        '\tmv debian/libpcre3/usr/lib/$(DEB_HOST_MULTIARCH)/libpcre.so.* debian/libpcre3/lib/$(DEB_HOST_MULTIARCH)\n']
for d in drop:
    assert s.count(d) == 1, d; s = s.replace(d, '')
old = '\tln -sf /lib/$(DEB_HOST_MULTIARCH)/libpcre.so.3 debian/libpcre3-dev/usr/lib/$(DEB_HOST_MULTIARCH)/libpcre.so\n'
assert s.count(old) == 1
s = s.replace(old, '\tln -sf libpcre.so.3 debian/libpcre3-dev/usr/lib/$(DEB_HOST_MULTIARCH)/libpcre.so\n')
open(p, 'w').write(s); print('rules: library kept in /usr/lib')
PY
  OV=$(dpkg-parsechangelog -S Version)
  DEBFULLNAME="clouding.io build" DEBEMAIL="soporte@clouding.io" dch -b -v "$OV+ubuntu26.04.1+cldn${CLDN_N:-2}" -D resolute "Rebuild of Ubuntu noble pcre3 $OV for Ubuntu 26.04 (php-repos.clouding.io): PCRE 8.x, needed by PHP 5.6-7.2. Only change: libpcre.so.3 stays in /usr/lib/<triplet> (merged /usr) instead of being moved to /lib. Rebuild ${CLDN_N:-1}: maintainer/changelog address soporte@clouding.io."
  mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control
  DEB_BUILD_OPTIONS="nocheck parallel=4" dpkg-buildpackage -us -uc -sa
  cp ../*.deb ../*.dsc ../*.debian.tar.* ../*.orig.tar.* ../*.changes $O/packages/ 2>/dev/null || cp ../*.deb $O/packages/; rm -f $O/packages/*-build-deps_* $O/packages/*-dbg_*
  dpkg-deb -c $O/packages/libpcre3_*.deb | grep -q './usr/lib/x86_64-linux-gnu/libpcre.so.3'
) > $O/build.log 2>&1; echo $? > $O/build.exit
