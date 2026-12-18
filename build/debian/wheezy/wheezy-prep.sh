# Sourced by build-wheezy.sh inside the unpacked Sury source (debian/ present), after the trusty-style edits
# (debhelper compat 9, no systemd). Debian 7 wheezy build-env changes, all documented in the changelog (WHEEZYNOTE).
# User rulings 2026-10-25: same approach as trusty (its counterpart), PHP's bundled gd/zip/pcre allowed, mod_php for
# wheezy's Apache 2.2.
WHEEZYNOTE=""
wn() { WHEEZYNOTE="$WHEEZYNOTE $1"; }
for f in debian/control debian/control.in; do
  [ -f "$f" ] || continue
  # bundled PCRE (wheezy has 8.30, Sury's packaging wants >= 8.35): the runtime dependency stays the plain libpcre3
  sed -i -E 's/libpcre3-dev \(>= [^)]*\)/libpcre3-dev/; s/libpcre3 \(>= [^)]*\)/libpcre3/' "$f"
  # (PHP >= 7.3: PCRE2, which wheezy does not have at all: bundled pcre2lib, no libpcre2 build/runtime dependency)
  sed -i -E '/^[[:space:]]*libpcre2-dev( \([^)]*\))?,[[:space:]]*$/d; s/libpcre2-dev( \([^)]*\))?, ?//' "$f"
  # bundled GD (wheezy's libgd2 is 2.0.36, PHP's external-GD support needs >= 2.1)
  sed -i -E 's/libgd-dev \(>= 2\.1\.0\) \| libgd2-dev/libjpeg-dev, libpng-dev, libfreetype6-dev, libxpm-dev/' "$f"
  # bundled libzip for PHP < 7.3 (wheezy has 0.10); PHP >= 7.3 use libzip4 1.1.2 (deps package, Debian stretch)
  if dpkg --compare-versions "$PV" lt 7.3; then sed -i -E '/^[[:space:]]*libzip-dev( \([^)]*\))?,[[:space:]]*$/d; s/libzip-dev( \([^)]*\))?, ?//' "$f"; fi
  # wheezy's tidy is the 2009 libtidy 0.99 (API supported by PHP < 7.4's ext/tidy)
  sed -i -E 's/libtidy-dev \(>= [^)]*\)/libtidy-dev/' "$f"
  # PHP < 7.2 has no ext/sodium; wheezy has no libsodium
  if dpkg --compare-versions "$PV" lt 7.2; then sed -i -E '/^[[:space:]]*libsodium-dev,[[:space:]]*$/d' "$f"; fi
  # Apache httpd 2.2 (wheezy): apxs2 from apache2-prefork-dev, no dh-apache2 (Apache 2.4 packaging helper)
  sed -i -E 's/apache2-dev \(>= 2\.4[^)]*\)/apache2-prefork-dev/; /^[[:space:]]*dh-apache2,[[:space:]]*$/d; s/dh-apache2, ?//; /^[[:space:]]*apache2-bin \(>= 2\.4[^)]*\),[[:space:]]*$/d; s/apache2-bin \(>= 2\.4[^)]*\), ?//' "$f"
  # sysvinit on wheezy/precise: no systemd | systemd-tmpfiles runtime dependency (the trusty edit only covers control,
  # which the build regenerates from control.in)
  sed -i -E '/^[[:space:]]*systemd \| systemd-tmpfiles,?[[:space:]]*$/d; s/systemd \| systemd-tmpfiles, ?//; s/, ?systemd \| systemd-tmpfiles//' "$f"
  # (precise has libedit2 2.11-20080614-3ubuntu2: Sury's hard-coded php-cli minimum lowered, see precise-substvars)
  sed -i 's/libedit2 (>= 2\.11-20080614-4)/libedit2 (>= 2.11-20080614-3)/' "$f"
  # PHP >= 8.4 link the private static SQLite 3.31.1 (symbol-isolated, as on xenial/trusty): no version on the build-only
  # libsqlite3-dev (wheezy: 3.7.13; PHP 8.5's control asks for >= 3.7.17)
  if dpkg --compare-versions "$PV" ge 8.4; then sed -i -E 's/libsqlite3-dev \(>= [^)]*\)/libsqlite3-dev/' "$f"; fi
  # Ubuntu-only build helper (the Debian alternative locales-all is used)
  sed -i -E 's/locales-all \| language-pack-de/locales-all/' "$f"
  # the Apache 2.2 module package depends on the 2.2 MPM it supports (as wheezy's own libapache2-mod-php5)
  python3 - "$f" <<'PYA'
import re, sys
p = sys.argv[1]; c = open(p).read()
parts = c.split('\n\n')
for i, s in enumerate(parts):
    if re.search(r'^Package: libapache2-mod-php', s, re.M) and 'apache2.2-common' not in s:
        parts[i] = re.sub(r'^Depends: ', 'Depends: apache2-mpm-prefork | apache2-mpm-itk,\n         apache2.2-common,\n         ', s, count=1, flags=re.M)
open(p, 'w').write('\n\n'.join(parts))
PYA
done
grep -n 'apache2\.2-common\|apache2-prefork-dev' debian/control | head -3
! grep -qE 'dh-apache2|libgd-dev \(>=|apache2-dev \(>= 2\.4' debian/control
wn "Debian 7 wheezy build-env: PHP's bundled PCRE and GD (wheezy's libpcre3 8.30 / libgd2 2.0.36 are older than Sury's packaging needs)$(dpkg --compare-versions "$PV" lt 7.3 && echo ', bundled libzip (wheezy has 0.10)'); libtidy 0.99;"
# private libraries (option A, as trusty: Ubuntu focal sources, /usr/lib/php-cldn/<lib>, RPATH only, built for wheezy in
# wheezy-privlibs): ICU 57 (Debian stretch) for PHP >= 7.4 (needs ICU >= 50.1, wheezy has 4.8); libxml2 2.9.10 and libcurl 7.68 for
# PHP 8.0-8.3 (need libxml2 >= 2.9.0 / libcurl >= 7.29; PHP >= 8.4 uses the trusty block with libpq too). WPRIV lists
# them for the PKG_CONFIG_PATH/RPATH setup after the build dependencies are installed.
WPRIV=""
if dpkg --compare-versions "$PV" ge 7.4; then
  cp -f /work/wheezy-privlibs/out/php-cldn-*.deb /tmp/localdeps/; (cd /tmp/localdeps && dpkg-scanpackages -m . /dev/null 2>/dev/null > Packages); apt-get update -q >/dev/null 2>&1
  for f in debian/control debian/control.in; do [ -f "$f" ] && sed -i -E 's/libicu-dev( \([^)]*\))?/php-cldn-icu-dev/' "$f"; done
  WPRIV="icu"
  if dpkg --compare-versions "$PV" lt 8.4 && dpkg --compare-versions "$PV" ge 8.0; then
    for f in debian/control debian/control.in; do [ -f "$f" ] && sed -i -E 's/libxml2-dev( \([^)]*\))?/php-cldn-libxml2-dev/; s/libcurl4-openssl-dev \| libcurl-dev/php-cldn-curl-dev/' "$f"; done
    WPRIV="$WPRIV libxml2 curl"
  fi
  # (PHP >= 8.4: ext/xsl needs libxslt >= 1.1.28, wheezy has 1.1.26: private libxslt 1.1.34 against the private libxml2)
  if dpkg --compare-versions "$PV" ge 8.4; then
    for f in debian/control debian/control.in; do [ -f "$f" ] && sed -i -E 's/libxslt1-dev( \([^)]*\))?/php-cldn-libxslt-dev/' "$f"; done
    grep -q 'php-cldn-libxslt-dev' debian/control; WPRIV="$WPRIV libxslt"
  fi
  grep -n 'php-cldn-' debian/control | head -6
  wn "private $(echo $WPRIV | sed 's/icu/ICU 57.1/; s/libxml2/libxml2 2.9.10/; s/curl/libcurl 7.68/; s/libxslt/libxslt 1.1.34/' | sed 's/ \([a-zA-Z]\)/, \1/g') (php-cldn-* packages: ICU from Debian stretch, libxml2/curl from Ubuntu focal; used only by these packages through their RPATH);"
fi
# PHP >= 8.4 dropped Apache 2.2 support (configure requires httpd 2.4): the same php8X-cldn-apache22.patch as for
# EL6 (restores the conditionals PHP 8.3 still had) as a quilt patch, and the 2.2 httpd binary for configure's probe
if dpkg --compare-versions "$PV" ge 8.4; then
  # (made against Remi's tree: pushed with fuzz and refreshed against Sury's, dpkg-source applies patches without fuzz)
  cp /work/rpm/php$(echo $PV | tr -d .)-cldn-apache22.patch debian/patches/cldn-apache22.patch; echo cldn-apache22.patch >> debian/patches/series
  export QUILT_PATCHES=debian/patches; quilt push -q --fuzz=2 >/dev/null; quilt refresh --no-timestamps --no-index >/dev/null; quilt pop -q >/dev/null; quilt push -q --fuzz=0 >/dev/null; quilt applied | tail -1
  for f in debian/control debian/control.in; do [ -f "$f" ] && sed -i 's/apache2-prefork-dev,/apache2-prefork-dev, apache2-mpm-prefork,/' "$f"; done
  grep -q 'apache2-mpm-prefork' debian/control
  wn "Apache httpd 2.2 support restored in the apache2handler SAPI (debian/patches/cldn-apache22.patch, as for EL6; PHP >= 8.4 requires httpd 2.4);"
fi
# PHP >= 8.4: the new IR-based opcache JIT, built by GCC 4.7, crashes while initialising its buffer at startup of the
# non-CLI SAPIs (even with Sury's opcache.jit=off); the older JIT of 8.0-8.3 works (tested). Built without the JIT;
# opcache itself is unchanged
if dpkg --compare-versions "$PV" ge 8.4 && [ -f debian/rules.d/opcache.mk ]; then
  sed -i 's/^\(opcache_config[[:space:]]*:= --enable-opcache\) /\1 --disable-opcache-jit /' debian/rules.d/opcache.mk; grep -q -- '--disable-opcache-jit' debian/rules.d/opcache.mk
  wn "opcache without JIT (PHP 8.4's IR JIT built by GCC 4.7 crashed at startup; opcache itself unchanged);"
fi
# PHP >= 7.4 (bundled libtool 1.5.26): wheezy's dpkg-buildflags puts -fPIE in CFLAGS and libtool adds -fPIC after it;
# GCC 4.7 then keeps PIE code generation (direct PC32 calls to exported functions) and the shared modules fail to link.
# Built with hardening=+all,-pie (all other hardening kept; wheezy's own packages are not PIE either)
if dpkg --compare-versions "$PV" ge 7.4; then
  sed -i -E 's/^(export DEB_BUILD_MAINT_OPTIONS = hardening=\+all)( |$)/\1,-pie\2/' debian/rules; grep -q 'hardening=+all,-pie' debian/rules
  wn "hardening=+all,-pie (GCC 4.7 keeps PIE code generation when -fPIC follows -fPIE: shared modules failed to link);"
fi
# PHP >= 8.2 requires a C++11 compiler (ext/intl). Wheezy's GCC 4.7 fails autoconf's C++11 probe only on "constexpr
# auto" in a variadic template (a GCC 4.7 bug, not used by PHP): the probe result is preset, the C++ code is compiled
# with -std=gnu++11 (DEB_CXXFLAGS_APPEND) as on trusty and must then compile and pass the intl tests
if dpkg --compare-versions "$PV" ge 8.2; then export ax_cv_cxx_compile_cxx11=yes ax_cv_cxx_compile_cxx11__std_cpp11=yes ax_cv_cxx_compile_cxx11__std_cpp0x=yes; wn "GCC 4.7: autoconf C++11 probe preset (GCC 4.7 fails only its constexpr-auto variadic case; intl built with -std=gnu++11);"; fi
# configure: bundled PCRE / GD / libzip
sed -i 's#--with-pcre-regex=/usr#--with-pcre-regex#; /^[[:space:]]*--with-external-pcre \\$/d' debian/rules
sed -i 's#--with-gd=shared,/usr#--with-gd=shared#; s#--enable-gd=shared,/usr#--enable-gd=shared#' debian/rules.d/ext-gd.mk
# (PHP >= 7.4 bundled GD: image formats are enabled explicitly; WebP needs libwebp >= 0.2, wheezy has 0.1.3)
GDW=""; pkg-config --atleast-version=0.2.0 libwebp 2>/dev/null && GDW=" --with-webp"
sed -i "s#--with-external-gd\$#--with-freetype --with-jpeg --with-xpm$GDW#" debian/rules.d/ext-gd.mk
if dpkg --compare-versions "$PV" lt 7.3; then sed -i '/--with-libzip=\/usr/d; s/--with-zlib-dir=\/usr \\$/--with-zlib-dir=\/usr/' debian/rules.d/ext-zip.mk; fi
grep -nE 'pcre' debian/rules || true; grep -nE 'gd' debian/rules.d/ext-gd.mk || true; cat debian/rules.d/ext-zip.mk
! grep -q -- '--with-external-pcre\|--with-external-gd' debian/rules debian/rules.d/ext-gd.mk
# PHP 5.6/7.0: Sury's patch ports ext/tidy to tidy-html5 only (tidybuffio.h); wheezy has the classic libtidy 0.99, which
# upstream PHP 5.6/7.0 support as they are: that patch is not applied (PHP >= 7.1 handles both libraries itself)
TY=$(ls debian/patches/*Adjust-tidy-extension-for-tidy-html5* 2>/dev/null | head -1)
if [ -n "$TY" ]; then
  export QUILT_PATCHES=debian/patches; quilt pop -a -q >/dev/null
  sed -i "/^$(basename $TY)\$/d" debian/patches/series; rm -f $TY; quilt push -a -q >/dev/null
  grep -q '"buffio.h"' ext/tidy/tidy.c; wn "ext/tidy for wheezy's libtidy 0.99 (upstream code; $(basename $TY) not applied);"
fi
# PHP < 7.2 compares the ICU pkg-config version with "40" (true only for ICU >= 49 numbering); wheezy's ICU is
# 4.8.1.1: ext/intl is located through ICU's own icu-config instead (--with-icu-dir=/usr)
if grep -q 'atleast-version=40 icu-uc' acinclude.m4 && [ -f debian/rules.d/ext-intl.mk ]; then
  sed -i 's#^intl_config      := --enable-intl=shared$#intl_config      := --enable-intl=shared --with-icu-dir=/usr#' debian/rules.d/ext-intl.mk
  grep -q -- '--with-icu-dir=/usr' debian/rules.d/ext-intl.mk; wn "ICU 4.8 located with icu-config (--with-icu-dir=/usr; PHP < 7.2's pkg-config check needs ICU >= 49 numbering);"
fi
# Apache 2.2: no "dh --with apache2"; the module's .load/.conf go to /etc/apache2/mods-available (2.2 access syntax)
# and it is enabled with a2enmod on first install / disabled on removal, as wheezy's own libapache2-mod-php5 does
sed -i -E 's/ --with apache2//' debian/rules
grep -q '^override_dh_apache2:' debian/rules
sed -i 's#^\tdh_apache2 --conditional=php_enable$#\t/work/wheezy/dh-apache22 $(PHP_APACHE2) $(PHP_NAME_VERSION)#' debian/rules
grep -q 'dh-apache22' debian/rules
# (the old override target only runs with the apache2 add-on: hook it into dh_installinit, which runs before dh_installdeb)
sed -i 's#^override_dh_installinit:$#override_dh_installinit: override_dh_apache2#' debian/rules
grep -n '^override_dh_installinit\|^override_dh_apache2\|dh-apache22' debian/rules
! grep -q 'systemd-tmpfiles' debian/control
# the same packages are used for Ubuntu 12.04 precise: minimum library versions lowered to precise's where wheezy's
# symbols files ask for more than the symbols used need (precise-substvars; verified by loading/testing on precise)
if grep -qE '^override_dh_gencontrol-(arch|indep):' debian/rules; then
  # Sury's PHP rules write their own substvars (phpapi Provides, libtool Depends) in override_dh_gencontrol-arch/-indep:
  # run precise-substvars inside those recipes, just before their dh_gencontrol (a separate override_dh_gencontrol
  # target would replace them and drop those substvars)
  awk '/^override_dh_gencontrol-(arch|indep):/{t=1} t && /^\tdh_gencontrol/{print "\t/work/wheezy/precise-substvars"; t=0} {print}' debian/rules > debian/rules.new
  cat debian/rules.new > debian/rules; rm debian/rules.new
  [ "$(grep -c '/work/wheezy/precise-substvars' debian/rules)" -ge 1 ]; ! grep -q '^override_dh_gencontrol:' debian/rules
elif grep -q '^override_dh_gencontrol:' debian/rules; then
  sed -i 's#^override_dh_gencontrol:$#override_dh_gencontrol:\n\t/work/wheezy/precise-substvars#' debian/rules
else
  printf '\noverride_dh_gencontrol:\n\t/work/wheezy/precise-substvars\n\tdh_gencontrol\n' >> debian/rules
fi
grep -nE -B1 -A1 "precise-substvars|^override_dh_gencontrol" debian/rules || true
wn "Also for Ubuntu 12.04 precise: no systemd dependency; libxml2/libedit2/libacl1 minimum versions set to precise's (all symbols present there).";
wn "Apache httpd 2.2: mod_php built with wheezy's apxs2, module files in mods-available (2.2 access syntax), enabled with a2enmod on first install as wheezy's libapache2-mod-php5."
