#!/bin/bash
# Inside the release's container: build one private library package php-cldn-<lib> from a distribution's source package
# (upstream tarball + all its patches, unchanged) with our own packaging in /work/pecl/privlibs/<lib>/debian.
# usage: [PRIVLIB_SRC=<dir>] build-privlib.sh <lib> <source .dsc in /work/pecl/src or PRIVLIB_SRC>   (output: /work/pecl/out/<release>/privlibs/)
L=$1; DSC=$2; SD=${PRIVLIB_SRC:-/work/pecl/src}; export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
if [ -f /etc/lsb-release ]; then . /etc/lsb-release; C=$DISTRIB_CODENAME; R=ubuntu$DISTRIB_RELEASE.1; else C=wheezy; R=debian7.1; fi
O=/work/pecl/out/$C/privlibs; mkdir -p $O; N=php-cldn-$L
rm -f $O/build-$L.exit   # (no stale exit file while this build runs)
(
  set -ex
  apt-get update -q; apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt ca-certificates
  # the release's own rebuilt build dependencies (deps component), as for its PHP builds, and the private libraries
  # already built for this release (e.g. libassuan builds on php-cldn-gpg-error)
  mkdir -p /tmp/ld; for d in /work/deps/$C /work/pecl/out/$C/privlibs; do cp $d/*.deb /tmp/ld/ 2>/dev/null || true; done
  if ls /tmp/ld/*.deb >/dev/null 2>&1; then rm -f /tmp/ld/*-build-deps_*; (cd /tmp/ld && dpkg-scanpackages -m . /dev/null > Packages 2>/dev/null)
    echo "deb [trusted=yes] file:/tmp/ld ./" > /etc/apt/sources.list.d/ld.list; apt-get update -q; fi
  WHEEZYNOTE=""; [ "$C" = wheezy ] && . /work/pecl/wheezy-patch.sh
  PRENOTE=""; [ -f /work/pecl/privlibs/$L/prebuild.sh ] && . /work/pecl/privlibs/$L/prebuild.sh
  UV=$(sed -n 's/^Version: //p' $SD/$DSC | head -1 | sed 's/^[0-9][0-9]*://'); UPV=${UV%-*}
  # the distribution's upstream tarball, unchanged, as our orig tarball; its patches go into our debian/patches
  rm -rf /b && mkdir -p /b && cd /b; ORIG=$(ls $SD/$(sed -n 's/^Source: //p' $SD/$DSC | head -1)_$UPV.orig.tar.* | head -1)
  cp $ORIG ${N}_$UPV.orig.tar.${ORIG##*.tar.}; mkdir x; tar xf ${N}_$UPV.orig.tar.* -C x; mv x/* $N-$UPV; rmdir x
  rm -rf $N-$UPV/debian   # (an upstream debian/ directory, e.g. librdkafka's, is replaced by our packaging)
  mkdir -p $N-$UPV/debian; cp -a /work/pecl/privlibs/$L/debian/. $N-$UPV/debian/
  if ls $SD/${DSC%.dsc}.debian.tar.* >/dev/null 2>&1; then
    DT=$(ls $SD/${DSC%.dsc}.debian.tar.* | head -1); mkdir /tmp/dt; tar xf $DT -C /tmp/dt; mkdir -p $N-$UPV/debian/patches; if [ -d /tmp/dt/debian/patches ]; then cp -a /tmp/dt/debian/patches/. $N-$UPV/debian/patches/; fi; rm -rf /tmp/dt
  else
    # (source format 1.0, e.g. pcre2: the distribution's changes to the upstream files, i.e. its .diff.gz without its
    # debian/ directory, become one patch, debian-diff.patch, applied first)
    mkdir -p $N-$UPV/debian/patches; zcat $SD/${DSC%.dsc}.diff.gz | awk '/^--- /{h=$0; next} /^\+\+\+ /{k=($2 !~ /\/debian\//); if(k) print h} k' > $N-$UPV/debian/patches/debian-diff.patch
    echo debian-diff.patch > $N-$UPV/debian/patches/series; grep -c '^+++ ' $N-$UPV/debian/patches/debian-diff.patch
  fi
  touch $N-$UPV/debian/patches/series
  # per-library adjustment of the distribution's patch files after the copy (privlibs/<lib>/postpatches.sh, documented in the changelog)
  [ -f /work/pecl/privlibs/$L/postpatches.sh ] && . /work/pecl/privlibs/$L/postpatches.sh
  # our own patches, after the distribution's (each documented in its header)
  for p in /work/pecl/privlibs/$L/patches-cldn/*.patch; do [ -f "$p" ] || continue; cp "$p" $N-$UPV/debian/patches/; basename "$p" >> $N-$UPV/debian/patches/series; done
  echo "patches: $(grep -vc '^#' $N-$UPV/debian/patches/series)"
  cd $N-$UPV; V="$UV+$R+cldn${CLDN_N:-1}"
  DEBFULLNAME='clouding.io' DEBEMAIL=soporte@clouding.io dch --create --package $N -v "$V" -D $C "Private $L for the PHP extension packages of php-repos.clouding.io on this release: the upstream source and all patches of the distribution source package ${DSC%.dsc} (unchanged), installed under /usr/lib/php-cldn/$L and used only through the RPATH of those packages; the system's own $L (if any) is not replaced. Own minimal packaging.$WHEEZYNOTE$PRENOTE"
  for so in $(sed -n 's#^usr/lib/php-cldn/[^/]*/lib/\(lib[^/]*\)\.so\.\*$#\1#p' debian/$N.install); do m=$(echo "$so" | tr -c 'A-Za-z0-9\n' '_'); eval m=\${SOMAJOR_$m:-${SOMAJOR:-6}}; echo "$so $m $N (>= $V)"; done > debian/$N.shlibs; cat debian/$N.shlibs
  # (Ubuntu 12.04 precise uses the wheezy packages: wheezy's minimum versions lowered to precise's)
  if [ "$C" = wheezy ]; then grep -q '^override_dh_gencontrol:' debian/rules || printf '\noverride_dh_gencontrol:\n\t/work/wheezy/precise-substvars\n\tdh_gencontrol\n' >> debian/rules; fi
  # optional delegate libraries, used when the release has them
  for p in libwebp-dev libopenjp2-7-dev; do apt-cache show $p >/dev/null 2>&1 && apt-get -y -q install --no-install-recommends $p || true; done
  mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control || { dpkg-checkbuilddeps || /work/wheezy/install-bdeps; }
  DEB_BUILD_OPTIONS="nocheck parallel=4" dpkg-buildpackage -us -uc -sa
  cd ..; cp *.deb *.dsc *.debian.tar.* *.orig.* *.changes $O/; rm -f $O/*-build-deps_*
  for d in $O/${N}_*.deb; do dpkg-deb -c $d | awk '{print $6}' | grep -v '/$' | head -20; dpkg-deb -f $d Depends; done
  dpkg -i $O/${N}_*.deb $O/${N}-dev_*.deb; /usr/lib/php-cldn/$L/bin/MagickWand-config --version 2>/dev/null || true
) > $O/build-$L.log 2>&1
echo $? > $O/build-$L.exit
