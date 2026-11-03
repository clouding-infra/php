#!/bin/bash
# Inside the release's container: rebuild one of Ondrej Sury's PECL extension source packages (php-<ext>, Ubuntu 22.04
# upload of deb.sury.org) for this release, for every PHP version of this release the source supports (dh-php decides
# from the source's package.xml and the installed phpX.Y-dev). Only the changelog version and the documented
# build-environment changes of /work/pecl/tweaks/<source>.sh differ from Sury's source.
# usage: [CLDN_N=<n>] build-pecl.sh <source .dsc in /work/pecl/src>     output: /work/pecl/out/<release>/<source>/
DSC=$1; export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
if [ -f /etc/lsb-release ]; then . /etc/lsb-release; C=$DISTRIB_CODENAME; R=ubuntu$DISTRIB_RELEASE.1; RT="Ubuntu $DISTRIB_RELEASE $C"; else C=wheezy; R=debian7.1; RT="Debian 7 wheezy"; fi
S=$(sed -n 's/^Source: //p' /work/pecl/src/$DSC | head -1); O=${PECL_OUT:-/work/pecl/out/$C/$S}; O=${O/\/root\/php-repos-build/\/work}; rm -rf $O; mkdir -p $O/packages   # (fresh: no stale build.exit)
(
  set -ex
  # (a prepared base image of this release already has the toolchain and every phpX.Y-dev: /etc/pecl-base-ready)
  if [ ! -f /etc/pecl-base-ready ]; then
  case $C in trusty|xenial)
    grep -q "$C-backports" /etc/apt/sources.list || echo "deb http://archive.ubuntu.com/ubuntu $C-backports main restricted universe multiverse" >> /etc/apt/sources.list
    printf 'Package: debhelper dh-autoreconf dh-strip-nondeterminism libfile-stripnondeterminism-perl libdebhelper-perl dwz\nPin: release a=%s-backports\nPin-Priority: 500\n' $C > /etc/apt/preferences.d/backports-toolchain;;
  esac
  sed -i 's/^# *deb \(.*universe\)/deb \1/' /etc/apt/sources.list
  apt-get update -q; apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt ca-certificates xml2 liblist-moreutils-perl
  fi
  # local repository: the release's deps component, our PHP builds (phpX.Y-dev, php-all-dev, php-common), our private
  # libraries and build tools (dh-php), and the PECL packages already built for this release (some sources build-depend
  # on others, e.g. libvirt-php on php-imagick)
  mkdir -p /tmp/ld; for d in /work/deps/$C /work/out/$C/php*/packages /work/$C-privlibs/out /work/pecl/out/$C/privlibs /work/pecl/out/$C/tools /work/pecl/out/$C/*/packages; do cp $d/*.deb /tmp/ld/ 2>/dev/null || true; done
  rm -f /tmp/ld/*-dbgsym_* /tmp/ld/*-build-deps_*; (cd /tmp/ld && dpkg-scanpackages -m . /dev/null > Packages 2>/dev/null)
  echo "deb [trusted=yes] file:/tmp/ld ./" > /etc/apt/sources.list.d/ld.list
  printf 'Package: *\nPin: origin ""\nPin-Priority: 900\n' > /etc/apt/preferences.d/local-first; apt-get update -q
  # every PHP version of this release (dh-php builds the extension for each one the source supports)
  # (Debian 7 wheezy: our phpX.Y-dev there lacks its libtool dependency, which phpize needs: installed here)
  if [ ! -f /etc/pecl-base-ready ]; then
  [ "$C" = wheezy ] && apt-get -y -q install --no-install-recommends libtool
  apt-get -y -q install --no-install-recommends php-common dh-php php-all-dev $(apt-cache search --names-only '^php[0-9]\.[0-9]-dev$' | awk '{print $1}')
  fi
  /usr/sbin/phpquery -V | tr '\n' ' '; echo
  WHEEZYNOTE=""; [ "$C" = wheezy ] && . /work/pecl/wheezy-patch.sh
  # (PECL_BASE_ONLY=1: prepare the base image of this release and stop)
  if [ -n "$PECL_BASE_ONLY" ]; then touch /etc/pecl-base-ready; exit 0; fi
  rm -rf /b && mkdir -p /b && cd /b; dpkg-source --no-check -x /work/pecl/src/$DSC src; cd src
  OV=$(dpkg-parsechangelog | sed -n 's/^Version: //p'); NV=$(echo "$OV" | sed -E "s/\+ubuntu22\.04\.1\+deb\.sury\.org\+[0-9]+$/+$R+cldn${CLDN_N:-1}/")
  [ "$OV" != "$NV" ] || { echo "VERSION REWRITE FAILED: $OV"; exit 3; }
  # exactly the PHP versions Sury builds this source version for (old-series sources, e.g. php-apcu 5.1.22 for PHP
  # 5.6 only, would otherwise be built for every installed PHP): from sury-pecl-map.json
  MAPV=$( { command -v python3 >/dev/null && python3 /work/pecl/map-versions.py /work/pecl/sury-pecl-map.json "$S" "$OV"; } || python /work/pecl/map-versions.py /work/pecl/sury-pecl-map.json "$S" "$OV")
  if [ -n "$MAPV" ]; then
    export DH_PHP_VERSIONS_OVERRIDE="$MAPV"; echo "PHP versions (as Sury): $MAPV"
    # (dh-php's own mechanism: X-PHP-Versions in debian/control.in, used by gen-control for the package list too)
    if [ -f debian/control.in ]; then sed -i '/^X-PHP-Versions:/d' debian/control.in; sed -i "/^Source: /a X-PHP-Versions: $MAPV" debian/control.in
      /usr/share/dh-php/gen-control -a; grep -c '^Package: php[0-9]' debian/control
    else  # (no control.in: the per-version binary packages of the other PHP versions are dropped from debian/control)
      awk -v keep=" $MAPV " 'BEGIN{RS=""; ORS="\n\n"} { if (match($0, /(^|\n)Package: php[0-9]+\.[0-9]+-/)) { v=substr($0, RSTART, RLENGTH); sub(/.*Package: php/, "", v); sub(/-$/, "", v); if (index(keep, " " v " ") == 0) next } print }' debian/control > debian/control.cldn && mv debian/control.cldn debian/control
      grep '^Package: ' debian/control | tr '\n' ' '; echo; fi
  fi
  TWEAKNOTE=""; CLDN_GCC=""; . /work/pecl/phplibs.inc
  . /work/pecl/tweaks/_helpers.inc; [ -f /work/pecl/tweaks/$S.sh ] && . /work/pecl/tweaks/$S.sh
  # build-env (documented): a source that needs a newer compiler than the release has (C++17, C11 atomics...) sets
  # CLDN_GCC in its tweak: GCC $CLDN_GCC from the Ubuntu Toolchain test builds PPA, in this build container only. The
  # C++ runtime is linked statically and its symbols are not exported (-static-libstdc++ -static-libgcc
  # -Wl,--exclude-libs,ALL), so the packages need only the release's own libc
  if [ -n "$CLDN_GCC" ]; then
    case $C in
      trusty|xenial|bionic|focal)
        apt-get -y -q install --no-install-recommends gnupg curl ca-certificates
        curl -s --max-time 60 "https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x60C317803A41BA51845E371A1E9377A2BA9EF27F" | gpg --dearmor > /etc/apt/trusted.gpg.d/cldn-toolchain.gpg
        echo "deb http://ppa.launchpadcontent.net/ubuntu-toolchain-r/test/ubuntu $C main" > /etc/apt/sources.list.d/cldn-toolchain.list
        apt-get update -q; apt-get -y -q install --no-install-recommends gcc-$CLDN_GCC g++-$CLDN_GCC
        # (libtool links C++ shared objects with -nostdlib and an explicit -lstdc++, bypassing -static-libstdc++: the
        # development link to this GCC's shared libstdc++ is removed in this build container, so -lstdc++ takes its
        # static libstdc++.a; the release's own libstdc++6, older than this GCC's, is then not asked for)
        G=$(dirname $(g++-$CLDN_GCC -print-file-name=libstdc++.a)); [ -f $G/libstdc++.a ] && rm -f $G/libstdc++.so
        export CC=gcc-$CLDN_GCC CXX=g++-$CLDN_GCC;;
      wheezy)  # (no PPA for Debian 7: our build-only GCC 9.5 / CMake 3.25, pecl/buildtools/build-wheezy-toolchain.sh)
        tar xzf /work/pecl/out/wheezy/tools/cldn-toolchain.tar.gz -C /; export PATH=/opt/cldn-toolchain/bin:$PATH CC=/opt/cldn-toolchain/bin/gcc CXX=/opt/cldn-toolchain/bin/g++
        # (libtool links C++ shared objects with explicit -lstdc++ -lgcc_s, bypassing -static-libstdc++: the toolchain's
        # shared libstdc++ is removed, so its static, -fPIC libstdc++.a is linked in, and libgcc_s is the system's
        # libgcc_s.so.1 (libgcc1); neither toolchain library is installed on the target systems)
        rm -f /opt/cldn-toolchain/lib64/libstdc++.so* /opt/cldn-toolchain/lib64/*.la /opt/cldn-toolchain/lib64/libgcc_s.so*; ln -s /lib/x86_64-linux-gnu/libgcc_s.so.1 /opt/cldn-toolchain/lib64/libgcc_s.so
        # (glibc 2.13's <inttypes.h> defines PRId64 & co. for C++ only with __STDC_FORMAT_MACROS)
        export DEB_CXXFLAGS_APPEND="${DEB_CXXFLAGS_APPEND:+$DEB_CXXFLAGS_APPEND }-D__STDC_FORMAT_MACROS";;
      *) echo "CLDN_GCC: no newer GCC for $C yet"; exit 4;;
    esac
    # (with the per-version library wrappers of phplibs.inc, the wrappers stay the compilers and call this GCC)
    if [ -x /tmp/cldn-bin/cc ]; then export CLDN_REAL_CC=$CC CLDN_REAL_CXX=$CXX CC=/tmp/cldn-bin/cc CXX=/tmp/cldn-bin/c++; fi
    $CC --version | head -1
    export DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-static-libstdc++ -static-libgcc -Wl,--exclude-libs,ALL"
    TWEAKNOTE="$TWEAKNOTE Build-env: compiled with GCC $($CC -dumpversion) (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-only GCC; build container only; the release's GCC is too old for this code), C++ runtime linked statically and not exported."
  fi
  # build-env (documented): GCC 4.7 (Debian 7 wheezy) / 4.8 (Ubuntu 14.04 trusty) default to gnu89, but PHP >= 8.4's
  # own headers (restrict) and many extensions (for-loop declarations) are C99: C is compiled with -std=gnu99 there
  # (Ubuntu 26.04 resolute: GCC 15 defaults to C23, where "f()" declares no parameters, and makes incompatible pointer
  # types an error; Sury's builds use GCC 11, whose default is gnu17 with a warning: C is compiled the same way there)
  if [ "$C" = resolute ]; then
    export DEB_CFLAGS_APPEND="${DEB_CFLAGS_APPEND:+$DEB_CFLAGS_APPEND }-std=gnu17 -Wno-error=incompatible-pointer-types"
    TWEAKNOTE="$TWEAKNOTE Build-env: C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23 and errors; as with GCC 11)."
  fi
  if [ "$C" = trusty ] || [ "$C" = wheezy ]; then
    export DEB_CFLAGS_APPEND="${DEB_CFLAGS_APPEND:+$DEB_CFLAGS_APPEND }-std=gnu99"
    TWEAKNOTE="$TWEAKNOTE Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are C99)."
  fi
  # build-env (documented): where this release has a private library php-cldn-<lib> (a library it lacks or has too
  # old; /work/pecl/privlibs/<lib>/stands-for lists the system -dev packages it stands for), the source build-depends
  # on php-cldn-<lib>-dev instead, finds it under /usr/lib/php-cldn/<lib> (pkg-config, -I, -L) and links it with an
  # RPATH; the system library (if any) is neither used nor replaced
  # (also the private libraries of this release's PHP builds, /work/$C-privlibs/out: curl, libxml2, icu, libpq, libxslt)
  # (the private libraries of this release's PHP builds are chosen per PHP version: phplibs.inc)
  for sf in /work/pecl/privlibs/*/stands-for; do l=$(basename $(dirname $sf)); [ -f /work/pecl/privlibs/$l/README ] && continue; ls /work/pecl/out/$C/privlibs/php-cldn-$l-dev_*.deb 2>/dev/null | grep -q . || continue
    used=""; for dp in $(cat $sf); do e=$(echo "$dp" | sed 's/[.+]/\\&/g'); grep -qE "(^|[ ,])$e( |,|$)" debian/control || continue
      for f in debian/control debian/control.in; do [ -f $f ] && sed -i -E "s/(^|[ ,])$e( *\([^)]*\))?( *\|[^,]*)?([ ,]|$)/\1php-cldn-$l-dev\4/" $f; done; used="$used $dp"; done
    [ -n "$used" ] || continue; P=/usr/lib/php-cldn/$l
    # (a library marked STATIC (privlibs/<lib>/STATIC, user decision 2026-10-31) has its static library in lib/static/
    # of its -dev package (only .a files there): linked from there into the extension with its symbols hidden, so that
    # no other copy of it in the same process (a system library loaded by Apache or by another extension) can take its
    # place; no RPATH, no run-time dependency)
    if [ -f /work/pecl/privlibs/$l/STATIC ]; then
      export PKG_CONFIG_PATH="$P/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}" DEB_CPPFLAGS_APPEND="${DEB_CPPFLAGS_APPEND:+$DEB_CPPFLAGS_APPEND }-I$P/include" DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-L$P/lib/static"
      case " $DEB_LDFLAGS_APPEND " in *" -Wl,--exclude-libs,ALL "*) ;; *) DEB_LDFLAGS_APPEND="$DEB_LDFLAGS_APPEND -Wl,--exclude-libs,ALL";; esac
      grep -n "php-cldn-$l-dev" debian/control; CLDN_STATICLIBS="$CLDN_STATICLIBS $l"
      TWEAKNOTE="$TWEAKNOTE Build-env: built against the private php-cldn-$l (instead of${used}), linked statically with its symbols hidden (the system library is not used or replaced)."
      continue; fi
    export PKG_CONFIG_PATH="$P/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}" DEB_CPPFLAGS_APPEND="${DEB_CPPFLAGS_APPEND:+$DEB_CPPFLAGS_APPEND }-I$P/include" DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-L$P/lib -Wl,-rpath,$P/lib"
    grep -n "php-cldn-$l-dev" debian/control
    TWEAKNOTE="$TWEAKNOTE Build-env: built against the private php-cldn-$l (instead of${used}; under $P, used through the extension's RPATH; the system library is not used or replaced)."
  done
  # build-env (documented): trusty and wheezy have no debhelper >= 10: compat 9 (as for their PHP builds)
  if [ "$C" = trusty ] || [ "$C" = wheezy ]; then
    for f in debian/control debian/control.in; do [ -f $f ] && sed -i -E 's/debhelper-compat \(= [0-9]+\)/debhelper (>= 9)/; s/debhelper \(>= [0-9][0-9.~]*\)/debhelper (>= 9)/' $f; done
    echo 9 > debian/compat; grep -n 'debhelper' debian/control | head -2
    # (debhelper >= 10 includes dh_autoreconf; with compat 9 a "dh --with autoreconf" needs the dh-autoreconf package)
    if grep -q 'autoreconf' debian/rules && ! grep -q 'dh-autoreconf' debian/control; then
      sed -i -E '0,/debhelper \(>= 9\)/s//debhelper (>= 9), dh-autoreconf/' debian/control; grep -c dh-autoreconf debian/control; fi
    TWEAKNOTE="$TWEAKNOTE Build-env: debhelper compat 9 (the newest debhelper of this release)."
  fi
  DEBFULLNAME="clouding.io build" DEBEMAIL="soporte@clouding.io" dch -b -v "$NV" -D $C "Rebuild of Sury $OV for $RT (php-repos.clouding.io), for the PHP versions of this release.${TWEAKNOTE}${WHEEZYNOTE}${CLDN_N:+ Rebuild cldn$CLDN_N.}"
  mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control
  # (every private library this build is set up for must really be installed: the compiler wrappers would otherwise
  # silently fall back to the system headers)
  for l in $CLDN_PHPLIBS; do dpkg -s php-cldn-$l-dev >/dev/null 2>&1 || { echo "php-cldn-$l-dev NOT INSTALLED"; exit 7; }; done
  # (a static private library brings the libraries it needs itself (its .pc Libs, which include its private ones), as
  # the extension's own configure may link only -l<lib>, e.g. php-rdkafka: they are added to the link, now installed;
  # as LDFLAGS come before the objects, kept with --no-as-needed)
  for l in $CLDN_STATICLIBS; do for pc in /usr/lib/php-cldn/$l/lib/pkgconfig/*.pc; do [ -f "$pc" ] || continue
    x=$(PKG_CONFIG_PATH=/usr/lib/php-cldn/$l/lib/pkgconfig pkg-config --libs-only-l $(basename $pc .pc) 2>/dev/null | sed -E "s/(^| )-l$(basename $pc .pc | sed 's/^lib//')( |$)/ /")
    [ -n "${x// /}" ] && export DEB_LDFLAGS_APPEND="$DEB_LDFLAGS_APPEND -Wl,--no-as-needed $x -Wl,--as-needed"; done; done
  echo "DEB_LDFLAGS_APPEND=$DEB_LDFLAGS_APPEND"
  # (CLDN_DBO: extra build options for an unpublished diagnostic build only, e.g. "nostrip")
  DEB_BUILD_OPTIONS="nocheck parallel=4${CLDN_DBO:+ $CLDN_DBO}" dpkg-buildpackage -us -uc -sa
  cd ..; for f in *.deb *.dsc *.changes *.buildinfo *.tar.*; do [ -e "$f" ] && cp "$f" $O/packages/; done; rm -f $O/packages/*-build-deps_*
  (cd $O/packages && sha256sum * > SHA256SUMS); ls $O/packages | grep '\.deb$'
) > $O/build.log 2>&1
echo $? > $O/build.exit
