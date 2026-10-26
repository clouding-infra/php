#!/bin/bash
# Inside ubuntu:14.04: build php-cldn-libxml2 and php-cldn-curl (private libraries for PHP 8.4/8.5 on trusty)
# from Ubuntu focal's upstream tarballs + Ubuntu patches with our own packaging (/work/trusty-privlibs/<lib>/debian)
export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8; W=/work/trusty-privlibs; O=$W/out; mkdir -p $O; ONLY="$*"   # (args: build only these, e.g. php-cldn-libpq; default all)
(
  set -e
  apt-get update -q; apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt ca-certificates
  # trusty's OpenSSL 1.1 (libssl-dev 1.1.1b) as used by its PHP 8.x builds: local repo of the trusty build deps
  mkdir -p /tmp/ld; cp /work/deps/trusty/*.deb /tmp/ld/; (cd /tmp/ld && dpkg-scanpackages -m . /dev/null > Packages 2>/dev/null)
  echo "deb [trusted=yes] file:/tmp/ld ./" > /etc/apt/sources.list.d/ld.list; apt-get update -q
  bld() { n=$1 up=$2 uv=$3 src=$4 orig=$5 drop=$6
    case " ${ONLY:-$n} " in *" $n "*) ;; *) return 0;; esac
    rm -f $O/${n}_* $O/${n}-dev_*; mkdir -p /b/$n && cd /b/$n
    cp $src/$orig ${n}_${uv}.orig.${orig##*.orig.}
    mkdir x; tar xf ${n}_${uv}.orig.* -C x; mv x/* $n-$uv; rmdir x
    cp -a $W/$up/debian $n-$uv/; mkdir -p $n-$uv/debian/patches
    tar xJf $(ls $src/${orig%%_*}_*.debian.tar.xz | head -1) -C /tmp --wildcards 'debian/patches/*'; cp /tmp/debian/patches/* $n-$uv/debian/patches/; rm -rf /tmp/debian
    [ -z "$drop" ] || for p in $drop; do sed -i "/^$p\$/d" $n-$uv/debian/patches/series; rm -f $n-$uv/debian/patches/$p; done
    echo "$n patches: $(grep -vc '^#' $n-$uv/debian/patches/series)"
    cd $n-$uv; mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control
    DEB_BUILD_OPTIONS="nocheck parallel=4" dpkg-buildpackage -us -uc -sa
    cd ..; cp *.deb *.dsc *.debian.tar.* *.orig.* *.changes $O/ ; rm -f $O/*-build-deps_*
    for d in $O/${n}_*.deb $O/${n}-dev_*.deb; do echo "== $(basename $d)"; dpkg-deb -c $d | awk '{print $6}' | grep -v '/$'; dpkg-deb -f $d Depends; done; }
  bld php-cldn-libxml2 libxml2 2.9.10+dfsg $W/src libxml2_2.9.10+dfsg.orig.tar.xz ""
  dpkg -i $O/php-cldn-libxml2_*.deb $O/php-cldn-libxml2-dev_*.deb
  bld php-cldn-libpq libpq 12.22 $W/src postgresql-12_12.22.orig.tar.gz ""
  bld php-cldn-icu icu 66.1 $W/src icu_66.1.orig.tar.gz ""
  bld php-cldn-curl curl 7.68.0 /work/curl/src curl_7.68.0.orig.tar.gz "90_gnutls.patch 99_nss.patch"
) > $O/build-${1:-all}.log 2>&1
echo $? > $O/build-${1:-all}.exit
