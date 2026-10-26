#!/bin/bash
# Inside debian/eol:wheezy: the trusty private libraries (php-cldn-*, same packaging and Ubuntu focal sources) for
# Debian 7 wheezy / Ubuntu 12.04 precise; only the changelog version/distribution differ (+debian7.1+cldn1, wheezy)
# from Ubuntu focal's upstream tarballs + Ubuntu patches with our own packaging (/work/trusty-privlibs/<lib>/debian)
export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8; W=/work/trusty-privlibs; O=/work/wheezy-privlibs/out; mkdir -p $O; ONLY="$*"   # (args: build only these, e.g. php-cldn-libpq; default all)
(
  set -e
  apt-get update -q; apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt ca-certificates python3
  # trusty's OpenSSL 1.1 (libssl-dev 1.1.1b) as used by its PHP 8.x builds: local repo of the trusty build deps
  mkdir -p /tmp/ld; cp /work/deps/wheezy/*.deb /tmp/ld/; (cd /tmp/ld && dpkg-scanpackages -m . /dev/null > Packages 2>/dev/null)
  echo "deb [trusted=yes] file:/tmp/ld ./" > /etc/apt/sources.list.d/ld.list; apt-get update -q
  bld() { n=$1 up=$2 uv=$3 src=$4 orig=$5 drop=$6
    case " ${ONLY:-$n} " in *" $n "*) ;; *) return 0;; esac
    rm -f $O/${n}_* $O/${n}-dev_*; mkdir -p /b/$n && cd /b/$n
    cp $src/$orig ${n}_${uv}.orig.${orig##*.orig.}
    mkdir x; tar xf ${n}_${uv}.orig.* -C x; mv x/* $n-$uv; rmdir x
    cp -a $W/$up/debian $n-$uv/; mkdir -p $n-$uv/debian/patches
    sed -i 's/+ubuntu14[.]04[.]1+cldn1/+debian7.1+cldn1/g' $n-$uv/debian/*.shlibs
    TV=$(cd $n-$uv && dpkg-parsechangelog | sed -n 's/^Version: //p'); WV=$(echo $TV | sed 's/+ubuntu14[.]04[.]1+cldn1$/+debian7.1+cldn1/')
    [ "$TV" = "$WV" ] || (cd $n-$uv && DEBFULLNAME='clouding.io build' DEBEMAIL=soporte@clouding.io dch -b -v $WV -D wheezy "Build for Debian 7 wheezy (also used for Ubuntu 12.04 precise): the same Ubuntu focal sources and packaging as $TV (trusty), for the php-repos.clouding.io PHP packages that need a newer library than wheezy has; private under /usr/lib/php-cldn, used only through their RPATH.")
    grep -q "$WV" $n-$uv/debian/*.shlibs 2>/dev/null || ! ls $n-$uv/debian/*.shlibs >/dev/null 2>&1
    # (also for Ubuntu 12.04 precise: wheezy minimum versions lowered to precise's, see /work/wheezy/precise-substvars)
    grep -q '^override_dh_gencontrol:' $n-$uv/debian/rules || printf '
override_dh_gencontrol:
	/work/wheezy/precise-substvars
	dh_gencontrol
' >> $n-$uv/debian/rules
    tar xJf $(ls $src/${orig%%_*}_*.debian.tar.xz | head -1) -C /tmp --wildcards 'debian/patches/*'; cp /tmp/debian/patches/* $n-$uv/debian/patches/; rm -rf /tmp/debian
    [ -z "$drop" ] || for p in $drop; do sed -i "/^$p\$/d" $n-$uv/debian/patches/series; rm -f $n-$uv/debian/patches/$p; done
    echo "$n patches: $(grep -vc '^#' $n-$uv/debian/patches/series)"
    cd $n-$uv; mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control || true
    dpkg-checkbuilddeps || /work/wheezy/install-bdeps
    DEB_BUILD_OPTIONS="nocheck parallel=4" dpkg-buildpackage -us -uc -sa
    cd ..; cp *.deb *.dsc *.debian.tar.* *.orig.* *.changes $O/ ; rm -f $O/*-build-deps_*
    for d in $O/${n}_*.deb $O/${n}-dev_*.deb; do echo "== $(basename $d)"; dpkg-deb -c $d | awk '{print $6}' | grep -v '/$'; dpkg-deb -f $d Depends; done; }
  bld php-cldn-libxml2 libxml2 2.9.10+dfsg $W/src libxml2_2.9.10+dfsg.orig.tar.xz ""
  dpkg -i $O/php-cldn-libxml2_*.deb $O/php-cldn-libxml2-dev_*.deb
  bld php-cldn-libpq libpq 12.22 $W/src postgresql-12_12.22.orig.tar.gz ""
  # (PHP >= 8.4 ext/xsl needs libxslt >= 1.1.28; built against the private libxml2 installed above)
  bld php-cldn-libxslt libxslt 1.1.34 /work/wheezy-deps/src libxslt_1.1.34.orig.tar.gz ""
  # (ICU 57.1 from Debian stretch: ICU >= 59 needs a newer C++11 compiler than wheezy's GCC 4.7)
  bld php-cldn-icu icu57 57.1 /work/wheezy-deps/src icu_57.1.orig.tar.gz ""
  bld php-cldn-curl curl 7.68.0 /work/curl/src curl_7.68.0.orig.tar.gz "90_gnutls.patch 99_nss.patch"
) > $O/build-${1:-all}.log 2>&1
echo $? > $O/build-${1:-all}.exit
