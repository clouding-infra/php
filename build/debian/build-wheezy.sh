#!/bin/bash
# Runs inside ubuntu:<release>. Rebuilds Sury sources (only changelog version + documented build-env relaxations).
# usage: [CLDN_N=<n>] build-wheezy.sh debian7 <parallel> <pkg...>   (in debian/eol:wheezy)   (CLDN_N: +cldnN release suffix, default 1)
REL=$1; PAR=$2; shift 2
export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
[ -f /etc/lsb-release ] || printf 'DISTRIB_ID=Debian\nDISTRIB_RELEASE=7\nDISTRIB_CODENAME=wheezy\n' > /etc/lsb-release
. /etc/lsb-release
# build-env (documented): GCC < 6 defaults to C++98; ICU >= 59 headers need C++11 (UChar = char16_t)
case $DISTRIB_CODENAME in wheezy|trusty|xenial) export DEB_CXXFLAGS_APPEND="-std=gnu++11";; esac
# build-env (documented): glibc < 2.26 bits/string2.h defines strncmp() as a macro under -O2, which breaks PHP >= 8.4
# calls like strncmp(s, ZEND_STRL("x")); -D__NO_STRING_INLINES only disables that inline macro (same libc function)
case $DISTRIB_CODENAME in wheezy|trusty|xenial) export DEB_CFLAGS_APPEND="-D__NO_STRING_INLINES";; esac
. /etc/lsb-release; C=$DISTRIB_CODENAME
O=/work/out/$C; mkdir -p $O/backports-debs
if [ "$DISTRIB_ID" != Debian ]; then
grep -q "$C-backports" /etc/apt/sources.list || echo "deb http://archive.ubuntu.com/ubuntu $C-backports main restricted universe multiverse" >> /etc/apt/sources.list
sed -i 's/^# *deb \(.*universe\)/deb \1/' /etc/apt/sources.list
# backports only for the build toolchain (debhelper & helpers)
cat > /etc/apt/preferences.d/backports-toolchain <<PIN
Package: debhelper dh-autoreconf dh-strip-nondeterminism libfile-stripnondeterminism-perl libdebhelper-perl dwz
Pin: release a=$C-backports
Pin-Priority: 500
PIN
fi
refresh_local() {   # local apt repo: this repository's deps component + php-common built for this release
  mkdir -p /tmp/localdeps; cp -f /work/deps/$C/*.deb /tmp/localdeps/ 2>/dev/null
  cp -f $O/php-defaults/packages/php-common_*.deb /tmp/localdeps/ 2>/dev/null
  (cd /tmp/localdeps && dpkg-scanpackages -m . /dev/null 2>/dev/null > Packages)
  echo "deb [trusted=yes] file:/tmp/localdeps ./" > /etc/apt/sources.list.d/localdeps.list
  apt-get update -q >/dev/null 2>&1
}
{ apt-get update -q && apt-get -y -q install --no-install-recommends build-essential devscripts equivs fakeroot dpkg-dev quilt lsb-release ca-certificates python3; } > $O/setup.log 2>&1; echo $? > $O/setup.exit
[ "$(cat $O/setup.exit)" = 0 ] || exit 10
refresh_local
for P in "$@"; do
  D=$O/$P; rm -rf $D; mkdir -p $D/build $D/packages
  (
    set -e
    cd $D/build
    cp /work/src/$P/*.orig* . 2>/dev/null || true
    DSC=$(ls /work/src/$P/*.dsc)
    if [ "$C" = wheezy ] && grep -q '\.asc$' $DSC; then
      sed -e '/\.asc$/d' -e '/^-----BEGIN PGP SIGNED MESSAGE-----$/,/^$/d' -e '/^-----BEGIN PGP SIGNATURE-----$/,$d' $DSC > ./$(basename $DSC); cp /work/src/$P/*.debian.tar.* .; DSC=./$(basename $DSC); rm -f ./*.asc
    fi
    dpkg-source -x $DSC srcdir
    cd srcdir
    # Debian 7 wheezy / Ubuntu 12.04 precise only: built WITHOUT Sury's "secure DNS telemetry" (startup queries to
    # telemetry.sury.org from php-fpm / mod_php): the patch is taken out of the quilt series (it also links libsodium
    # into those SAPIs), and php-defaults' php-common.mk no longer defines TELEMETRY_HOST/PORT/PK
    TELENOTE=""
    if [ "$C" = wheezy ]; then
    TELENOTE=" Built without Sury's DNS telemetry (no telemetry.sury.org queries): $([ "$P" = php-defaults ] && echo 'TELEMETRY defines removed from php-common.mk' || echo 'secure-DNS-telemetry patch not applied')."
    if [ "$P" = php-defaults ]; then
      sed -i '/^# Secure DNS Telemetry$/,/-DTELEMETRY_PK=/d' php-common.mk; ! grep -q 'TELEMETRY' php-common.mk
    else
      TP=$(ls debian/patches/*secure-DNS-telemetry* 2>/dev/null | head -1)
      if [ -n "$TP" ]; then
        export QUILT_PATCHES=debian/patches; quilt pop -a -q >/dev/null
        sed -i "/^$(basename $TP)\$/d" debian/patches/series; rm -f $TP; quilt push -a -q >/dev/null
        echo "telemetry patch removed: $(basename $TP)"
      fi
      ! grep -q 'secure-DNS-telemetry' debian/patches/series; ! grep -rq 'telemetry_check' sapi/fpm/fpm/fpm_main.c
    fi
    fi
    OV=$(dpkg-parsechangelog | sed -n 's/^Version: //p'); NV=$(echo "$OV" | sed -E "s/\+ubuntu22\.04\.1\+deb\.sury\.org\+1$/+$REL.1+cldn${CLDN_N:-1}/")
    [ "$OV" != "$NV" ] || { echo "VERSION REWRITE FAILED: $OV"; exit 3; }
    # build-env relaxation (documented): build against the release's own libpq, unless a libpq >= 10 is available
    # (xenial PHP >= 8.4: official PostgreSQL PGDG libpq 13 from apt-archive.postgresql.org, shipped in the repo deps)
    PQV=$(apt-cache policy libpq-dev 2>/dev/null | awk '/Candidate:/{print $2}' | sed 's/^[0-9]*://')
    if [ -z "$PQV" ] || dpkg --compare-versions "$PQV" lt 10; then
      sed -i -E 's/libpq-dev \(>= ?10(\.0)?\)/libpq-dev/' debian/control
    else
      echo "using libpq-dev $PQV (>= 10), no libpq relaxation"
    fi
    if [ "$C" = trusty ] || [ "$C" = wheezy ]; then  # build-env (documented): trusty/wheezy have no systemd/libsystemd
      sed -i -E '/^[[:space:]]*libsystemd-dev( \[linux-any\])?,[[:space:]]*$/d; s/libsystemd-dev( \[linux-any\])?, ?//' debian/control
      sed -i -E '/^[[:space:]]*systemd \| systemd-tmpfiles,?[[:space:]]*$/d; s/systemd \| systemd-tmpfiles, ?//; s/, ?systemd \| systemd-tmpfiles//' debian/control
      sed -i -E 's/^([[:space:]]*CONFIGURE_SYSTEMD[[:space:]]*:?=).*/\1/' debian/rules
      # build-env (documented): trusty only has debhelper 9.20131227 -> compat 9, no dh systemd add-on
      sed -i -E 's/debhelper \(>= [^)]*\)/debhelper (>= 9)/' debian/control
      [ -f debian/compat ] && [ "$(cat debian/compat)" -gt 9 ] && echo 9 > debian/compat
      sed -i -E 's/ --with systemd//' debian/rules
      # build-env (documented): GCC 4.8 does not know -Wincompatible-pointer-types (GCC 5+); the flag is a no-op there
      sed -i 's/ -Wno-error=incompatible-pointer-types//g' debian/rules
    fi
    WHEEZYNOTE=""; if [ "$C" = wheezy ] && [ "$P" != php-defaults ]; then PV=$(echo "$P" | sed 's/^php//'); . /work/wheezy/wheezy-prep.sh; fi
    # build-env (documented): PHP >= 8.4 pdo_firebird needs Firebird >= 3.0; on releases with an
    # older Firebird client, build without the interbase/pdo_firebird extension (package phpX.Y-interbase not produced).
    PV=$(echo "$P" | sed 's/^php//')
    FBV=$(apt-cache policy firebird-dev 2>/dev/null | awk '/Candidate:/{print $2}' | sed 's/^[0-9]*://')
    if dpkg --compare-versions "$PV" ge 8.4 && [ -n "$FBV" ] && dpkg --compare-versions "$FBV" lt 3.0; then
      rm -f debian/rules.d/ext-interbase.mk
      for f in debian/control debian/control.in; do
        [ -f "$f" ] || continue
        python3 - "$f" <<'PYFB'
import re, sys
p = sys.argv[1]
c = open(p, encoding='utf-8').read()
c = '\n\n'.join(s for s in c.split('\n\n') if not re.search(r'^Package: php[0-9.@A-Z_]*-interbase$', s, re.M))
c = re.sub(r'\n[ \t]+firebird-dev \[[^\n]*,', '', c)
open(p, 'w', encoding='utf-8').write(c)
PYFB
      done
      ! grep -q -- '-interbase$' debian/control
      ! grep -q 'firebird-dev' debian/control
      echo "built without interbase/pdo_firebird (system Firebird $FBV < 3.0)"
    fi
    PRIVNOTE=""
    if { [ "$C" = trusty ] || [ "$C" = wheezy ]; } && dpkg --compare-versions "$PV" ge 8.4; then
      # build-env (documented): PHP >= 8.4 needs libxml2 >= 2.9.4 and libcurl >= 7.61;
      # trusty has 2.9.1 / 7.35 -> private copies used only by these PHP packages: php-cldn-libxml2 / php-cldn-curl
      # (Ubuntu focal's patched libxml2 2.9.10 / curl 7.68.0 under /usr/lib/php-cldn/<lib>, found through the RPATH;
      # not registered with the dynamic linker, the system libxml2 / libcurl3 are not replaced)
      cp -f /work/$C-privlibs/out/php-cldn-*.deb /tmp/localdeps/; (cd /tmp/localdeps && dpkg-scanpackages -m . /dev/null 2>/dev/null > Packages); apt-get update -q >/dev/null 2>&1
      sed -i -E 's/libxml2-dev \(>= 2\.9\.4\)/php-cldn-libxml2-dev/; s/libcurl4-openssl-dev \| libcurl-dev/php-cldn-curl-dev/; s/ libpq-dev( \([^)]*\))?,/ php-cldn-libpq-dev,/' debian/control
      grep -nE 'php-cldn-(libxml2|curl|libpq)-dev' debian/control; ! grep -qE '(^|[ ,])libpq-dev' debian/control
      # pgsql/pdo_pgsql are configured with a PostgreSQL directory (/usr: trusty's pg_config 9.3): use the private libpq's
      # directory, with a pg_config for it created in this build container only (not part of any package)
      sed -i 's#--with-pgsql=shared,/usr#--with-pgsql=shared,/usr/lib/php-cldn/libpq#; s#--with-pdo-pgsql=shared,/usr#--with-pdo-pgsql=shared,/usr/lib/php-cldn/libpq#' debian/rules.d/ext-pgsql.mk
      grep -n 'php-cldn/libpq' debian/rules.d/ext-pgsql.mk
      PRIVPG=1
      # PHP >= 8.5 needs ICU >= 57.1, trusty has 52 -> private php-cldn-icu (Ubuntu focal's patched ICU 66.1 under
      # /usr/lib/php-cldn/icu, RPATH only; the system libicu52 is not replaced)
      PRIVICU=""; ICUNOTE=""
      if grep -qE 'libicu-dev \(>= [0-9.]+\)' debian/control; then
        sed -i -E 's/libicu-dev \(>= [0-9.]+\)/php-cldn-icu-dev/' debian/control; grep -n 'php-cldn-icu-dev' debian/control; PRIVICU=1; ICUNOTE=", ICU 66.1"
      fi
      # build-env (documented): GCC 4.8's libstdc++ has no std::max_align_t (PHP 8.4 C++ sources need it): quilt patch
      # using the global ::max_align_t (same type) on GCC < 4.9 only (PHP 8.5 no longer uses it)
      if grep -q 'typedef std::max_align_t zend_max_align_t;' Zend/zend_portability.h; then
        cp /work/trusty-privlibs/cldn-gcc48-max-align-t.patch debian/patches/; echo cldn-gcc48-max-align-t.patch >> debian/patches/series
        PRIVNOTE="$PRIVNOTE GCC 4.8: global ::max_align_t (debian/patches/cldn-gcc48-max-align-t.patch)."
      fi
      # build-env (documented): GCC 4.8 has no target("sha") attribute (GCC >= 4.9): no SHA-NI SHA-256 path there
      # (PHP's SSE2/portable SHA-256 is used, same results)
      cp /work/trusty-privlibs/cldn-gcc48-no-sha-ni.patch debian/patches/; echo cldn-gcc48-no-sha-ni.patch >> debian/patches/series
      PRIVNOTE="$PRIVNOTE GCC 4.8: no SHA-NI SHA-256 code (debian/patches/cldn-gcc48-no-sha-ni.patch)."
      PRIVNOTE=" $([ "$C" = wheezy ] && echo Wheezy || echo Trusty): private libxml2 2.9.10, libcurl 7.68, libpq 12.22${ICUNOTE} (php-cldn-libxml2, php-cldn-curl, php-cldn-libpq${PRIVICU:+, php-cldn-icu}; Ubuntu focal sources) used only by these packages through their RPATH.$PRIVNOTE"
    fi
    DEBFULLNAME="clouding.io build" DEBEMAIL="soporte@clouding.io" dch -b -v "$NV" -D $C "Rebuild of Sury $OV for $([ "$C" = wheezy ] && echo "Debian 7 wheezy (also used for Ubuntu 12.04 precise)" || echo "Ubuntu $REL $C") (php-repos.clouding.io).${PRIVNOTE}${WHEEZYNOTE}${TELENOTE} Build-env: libpq-dev version constraint relaxed to the release's libpq when it is < 10 (xenial PHP >= 8.4: official PostgreSQL PGDG libpq 13 instead); C++11 for ICU on old GCC; -D__NO_STRING_INLINES on old glibc; odbc.pc for old unixODBC; private static zlib 1.2.11 when system zlib < 1.2.11; private static SQLite 3.31.1 when system SQLite < 3.13; no pdo_firebird when Firebird < 3.0.${CLDN_N:+ Rebuild cldn$CLDN_N: maintainer/changelog address soporte@clouding.io.}"
    mk-build-deps -i -r -t "apt-get -y -q --no-install-recommends" debian/control || true
    # (wheezy apt cannot resolve mk-build-deps alternatives: first available alternative of each entry instead)
    if [ "$C" = wheezy ] && ! dpkg-checkbuilddeps >/dev/null 2>&1; then /work/wheezy/install-bdeps; fi
    # build-env (documented): old releases ship some libraries without the pkg-config file PHP looks for.
    # Generate a minimal .pc in the build container only (the library itself is the release's own).
    gen_pc() {  # $1=pc name  $2=header  $3=-l libs  $4=dpkg package for the version  $5=description
      if ! pkg-config --exists "$1" 2>/dev/null && [ -f "/usr/include/$2" ]; then
        local V; V=$(dpkg-query -W -f='${Version}' "$4" 2>/dev/null | sed -e 's/^[0-9]*://' -e 's/[-+~].*//' -e 's/\.dfsg.*//')
        mkdir -p /usr/lib/x86_64-linux-gnu/pkgconfig
        printf 'prefix=/usr\nexec_prefix=${prefix}\nlibdir=${exec_prefix}/lib/x86_64-linux-gnu\nincludedir=${prefix}/include\n\nName: %s\nDescription: %s (generated for the build by php-repos.clouding.io)\nVersion: %s\nLibs: -L${libdir} %s\nCflags: -I${includedir}\n' "$1" "$5" "$V" "$3" > "/usr/lib/x86_64-linux-gnu/pkgconfig/$1.pc"
        echo "generated $1.pc ($5 $V)"
      fi
    }
    gen_pc libsasl2   sasl/sasl.h  -lsasl2 libsasl2-dev "Cyrus SASL"
    gen_pc oniguruma  oniguruma.h  -lonig   libonig-dev  "Oniguruma"
    # (wheezy: libjpeg8 / libXpm without .pc files, which PHP >= 7.4 bundled GD looks up with pkg-config)
    gen_pc libjpeg    jpeglib.h    -ljpeg   libjpeg8-dev "libjpeg"
    gen_pc xpm        X11/xpm.h    -lXpm    libxpm-dev   "libXpm"
    if ! pkg-config --exists krb5 2>/dev/null && command -v krb5-config >/dev/null; then
      KV=$(krb5-config --version | awk '{print $NF}'); mkdir -p /usr/lib/x86_64-linux-gnu/pkgconfig
      printf 'prefix=/usr\nlibdir=/usr/lib/x86_64-linux-gnu\nincludedir=/usr/include\n\nName: krb5\nDescription: MIT Kerberos (generated for the build by php-repos.clouding.io)\nVersion: %s\nLibs: %s\nCflags: %s\n' "$KV" "$(krb5-config --libs krb5)" "$(krb5-config --cflags krb5)" > /usr/lib/x86_64-linux-gnu/pkgconfig/krb5.pc
      printf 'prefix=/usr\nlibdir=/usr/lib/x86_64-linux-gnu\nincludedir=/usr/include\n\nName: krb5-gssapi\nDescription: MIT Kerberos GSSAPI (generated for the build by php-repos.clouding.io)\nVersion: %s\nRequires: krb5\nLibs: %s\nCflags: %s\n' "$KV" "$(krb5-config --libs gssapi)" "$(krb5-config --cflags gssapi)" > /usr/lib/x86_64-linux-gnu/pkgconfig/krb5-gssapi.pc
      echo "generated krb5.pc / krb5-gssapi.pc ($(pkg-config --modversion krb5-gssapi))"
    fi
    # build-env (documented): unixODBC < 2.3.5 ships no odbc.pc; PHP >= 8.4 only detects unixODBC via pkg-config
    if ! pkg-config --exists odbc 2>/dev/null && [ -f /usr/include/sql.h ]; then
      UV=$(dpkg-query -W -f='${Version}' unixodbc-dev 2>/dev/null | sed 's/-.*//')
      mkdir -p /usr/lib/x86_64-linux-gnu/pkgconfig
      printf 'prefix=/usr\nexec_prefix=${prefix}\nlibdir=${exec_prefix}/lib/x86_64-linux-gnu\nincludedir=${prefix}/include\n\nName: odbc\nDescription: unixODBC (generated for the build by php-repos.clouding.io)\nVersion: %s\nLibs: -L${libdir} -lodbc\nCflags: -I${includedir}\n' "$UV" > /usr/lib/x86_64-linux-gnu/pkgconfig/odbc.pc
      echo "generated odbc.pc for unixODBC $UV"
    fi
    # build-env (documented): PHP >= 8.4 needs zlib >= 1.2.11; on releases with an older
    # system zlib, link PHP's built-in zlib STATICALLY against a private, symbol-isolated copy of Ubuntu focal's
    # patched zlib 1.2.11 (1:1.2.11.dfsg-2ubuntu1.5). The system zlib1g is not replaced on client machines.
    if dpkg --compare-versions "$(dpkg-query -W -f='${Version}' zlib1g-dev 2>/dev/null | sed 's/^[0-9]*://')" lt 1.2.11; then
      if [ ! -f /opt/zlib-static/lib/libz.a ]; then
        rm -rf /tmp/zbuild && cp -a /work/static-src/zlib-1.2.11.dfsg /tmp/zbuild
        ( cd /tmp/zbuild && CFLAGS="-O2 -fPIC -g" ./configure --static --prefix=/opt/zlib-static >/dev/null && make -j3 >/dev/null && make install >/dev/null )
        rm -f /opt/zlib-static/lib/libz.so*
        test -f /opt/zlib-static/lib/libz.a && grep -q '^Version: 1.2.11' /opt/zlib-static/lib/pkgconfig/zlib.pc
        echo "built static zlib 1.2.11 (private, -fPIC) in /opt/zlib-static"
      fi
      export PKG_CONFIG_PATH=/opt/zlib-static/lib/pkgconfig
      export DEB_LDFLAGS_APPEND="-Wl,--exclude-libs,libz.a"
      export DEB_CPPFLAGS_APPEND="-I/opt/zlib-static/include"
    fi
    for p in $(dpkg-query -W -f='${Package}\n'); do v=$(dpkg-query -W -f='${Version}' $p); apt-cache policy $p 2>/dev/null | grep -A2 -F " *** $v" | grep -q -- "-backports" && echo "$p=$v"; done | sort -u > $D/backports-used.txt
    (cd $O/backports-debs && for pv in $(cat $D/backports-used.txt); do ls ${pv%%=*}_* >/dev/null 2>&1 || apt-get download -q "$pv" >/dev/null 2>&1 || echo "BACKPORT_DOWNLOAD_FAIL $pv"; done)
    # build-env (documented): PHP >= 8.4 pdo_sqlite needs SQLite >= 3.13
    # (SQLITE_DBCONFIG_ENABLE_LOAD_EXTENSION); on releases with an older system SQLite, link the sqlite3/pdo_sqlite
    # extensions STATICALLY against a private, symbol-isolated copy of Ubuntu focal's patched SQLite 3.31.1
    # (3.31.1-4ubuntu0.7, built with Debian's compile options). The system libsqlite3-0 is not replaced on clients.
    if dpkg --compare-versions "$PV" ge 8.4 && dpkg --compare-versions "$(dpkg-query -W -f='${Version}' libsqlite3-dev 2>/dev/null)" lt 3.13; then
      if [ ! -f /opt/sqlite-static/lib/libsqlite3.a ]; then
        apt-get -y -q install --no-install-recommends tcl >/dev/null
        rm -rf /tmp/sqbuild && cp -a /work/static-src/sqlite3-src /tmp/sqbuild
        SQF=$(grep -o -- "-DSQLITE_[A-Z0-9_]*\(=[0-9]*\)\?" /tmp/sqbuild/debian/rules | sort -u | tr '\n' ' ')
        ( cd /tmp/sqbuild && CFLAGS="-O2 -fPIC -g $SQF" ./configure --disable-shared --enable-static --disable-tcl --disable-readline --disable-editline --prefix=/opt/sqlite-static >/dev/null && make -j3 >/dev/null && make install >/dev/null )
        rm -f /opt/sqlite-static/lib/libsqlite3.so* /opt/sqlite-static/lib/libsqlite3.la
        sed -i 's|^Libs: .*|Libs: -L${libdir} -lsqlite3 -lm -ldl -lpthread|' /opt/sqlite-static/lib/pkgconfig/sqlite3.pc
        test -f /opt/sqlite-static/lib/libsqlite3.a && grep -q '^Version: 3.31.1' /opt/sqlite-static/lib/pkgconfig/sqlite3.pc
        grep -q "define SQLITE_DBCONFIG_ENABLE_LOAD_EXTENSION" /opt/sqlite-static/include/sqlite3.h
        echo "built static SQLite 3.31.1 (private, -fPIC) in /opt/sqlite-static"
      fi
      export PKG_CONFIG_PATH=/opt/sqlite-static/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}
      export DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-Wl,--exclude-libs,libsqlite3.a"
      export DEB_CPPFLAGS_APPEND="-I/opt/sqlite-static/include${DEB_CPPFLAGS_APPEND:+ $DEB_CPPFLAGS_APPEND}"
    fi
    if [ -n "$PRIVNOTE" ]; then
      export PKG_CONFIG_PATH=/usr/lib/php-cldn/libxml2/lib/pkgconfig:/usr/lib/php-cldn/curl/lib/pkgconfig:/usr/lib/php-cldn/libpq/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}
      # (DT_RPATH, not RUNPATH: it also applies to the libraries loaded by PHP's modules, e.g. libxslt -> libxml2)
      export DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }-Wl,-rpath,/usr/lib/php-cldn/libxml2/lib -Wl,-rpath,/usr/lib/php-cldn/curl/lib -Wl,-rpath,/usr/lib/php-cldn/libpq/lib${PRIVICU:+ -Wl,-rpath,/usr/lib/php-cldn/icu/lib} -Wl,--disable-new-dtags"
      if [ -n "$PRIVICU" ]; then export PKG_CONFIG_PATH=/usr/lib/php-cldn/icu/lib/pkgconfig:$PKG_CONFIG_PATH; echo "private icu: $(pkg-config --modversion icu-uc)"; [ "$(pkg-config --modversion icu-i18n)" = 66.1 ]; fi
      echo "private libs: libxml2 $(pkg-config --modversion libxml-2.0), libcurl $(pkg-config --modversion libcurl), libpq $(pkg-config --modversion libpq)"
      [ "$(pkg-config --modversion libxml-2.0)" = 2.9.10 ] && [ "$(pkg-config --modversion libcurl)" = 7.68.0 ] && [ "$(pkg-config --modversion libpq)" = 12.22 ]
      PQ=/usr/lib/php-cldn/libpq; mkdir -p $PQ/bin
      { echo '#!/bin/sh'; echo "# build container only (php-repos.clouding.io): pg_config of the private libpq 12.22 in $PQ"
        echo 'for a in "$@"; do case "$a" in'
        echo "  --version) echo 'PostgreSQL 12.22';; --includedir|--pkgincludedir) echo '$PQ/include';; --includedir-server) echo '$PQ/include/postgresql/server';;"
        echo "  --libdir|--pkglibdir) echo '$PQ/lib';; --bindir) echo '$PQ/bin';; --cppflags) echo '-I$PQ/include';; --ldflags) echo '-L$PQ/lib';; --libs) echo '-lpq';;"
        echo '  *) echo "pg_config (php-repos build wrapper): unsupported option $a" >&2; exit 1;; esac; done'; } > $PQ/bin/pg_config
      chmod +x $PQ/bin/pg_config; echo "private pg_config: $($PQ/bin/pg_config --version) $($PQ/bin/pg_config --libdir)"; [ -f $PQ/include/libpq-fe.h ]
    fi
    if [ -n "$WPRIV" ]; then
      WR=""; for l in $WPRIV; do export PKG_CONFIG_PATH=/usr/lib/php-cldn/$l/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}; WR="$WR -Wl,-rpath,/usr/lib/php-cldn/$l/lib"; done
      # (DT_RPATH, not RUNPATH, as on trusty: it also applies to libraries loaded by the modules)
      export DEB_LDFLAGS_APPEND="${DEB_LDFLAGS_APPEND:+$DEB_LDFLAGS_APPEND }${WR# } -Wl,--disable-new-dtags"
      echo "wheezy private libs: $WPRIV icu=$(pkg-config --modversion icu-uc) libxml2=$(pkg-config --modversion libxml-2.0) curl=$(pkg-config --modversion libcurl 2>/dev/null)"
      [ "$(pkg-config --modversion icu-uc)" = 57.1 ]
    fi
    DEB_BUILD_OPTIONS="nocheck parallel=$PAR" dpkg-buildpackage -us -uc -sa
    cd ..
    for f in *.deb *.dsc *.changes *.buildinfo *.tar.* ; do [ -e "$f" ] && cp -v "$f" ../packages/; done
    rm -f ../packages/*-build-deps_*
    (cd ../packages && sha256sum * > SHA256SUMS)
  ) > $D/build.log 2>&1
  echo $? > $D/build.exit
  [ "$(cat $D/build.exit)" != 0 ] || rm -rf $D/build
  [ "$P" = php-defaults ] && refresh_local
done
echo ALL_DONE > $O/ALL_DONE
