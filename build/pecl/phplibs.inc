# (sourced by build-pecl.sh in the source tree, after the PHP version list ($MAPV / debian/control) is set)
# build-env (documented): this release's PHP builds use private copies of some libraries (php-cldn-curl, -libxml2,
# -icu, -libpq, -libxslt, /work/$C-privlibs) for some PHP versions only (e.g. Debian 7 wheezy: PHP >= 8.0, Ubuntu 14.04
# trusty: PHP >= 8.4) and the system libraries for the others. An extension must link the same copy as its own PHP
# version (two copies of one soname in a process do not work), so the choice is made per PHP version: small wrappers
# (pkg-config, cc/c++, curl-config, xml2-config, in /tmp/cldn-bin, build container only) give the build of each PHP
# version (its build-X.Y directory) the private library flags and RPATH only for the libraries its PHP uses. A PHP
# version whose PHP uses the system library, where that library is older than the extension requires, is left out.
CLDN_PHPLIBS=""; CLDN_PHPLIBS_SPLIT=""
PHPL=""; for l in curl libxml2 icu libpq libxslt; do ls /work/$C-privlibs/out/php-cldn-$l-dev_*.deb >/dev/null 2>&1 && PHPL="$PHPL $l"; done
# (libssh2, a private library of the PECL extensions: the system libcurl of some releases (Debian 7 wheezy) links the
# system libssh2, so a PHP version on the system curl has that libssh2 in its process once php-curl is loaded: its
# extensions use the system libssh2 too; the others use the private one)
SSHL=""; ls /work/pecl/out/$C/privlibs/php-cldn-libssh2-dev_*.deb >/dev/null 2>&1 && { SSHL=1; PHPL="$PHPL libssh2"; }
if [ -n "$PHPL" ]; then
  VERS=${MAPV:-$(/usr/sbin/phpquery -V | sort -V | tr '\n' ' ')}
  mkdir -p /tmp/cldn-ver
  CURLSSH=""; apt-cache show libcurl3 libcurl4 2>/dev/null | grep '^Depends:' | grep -q 'libssh2' && CURLSSH=1
  for v in $VERS; do apt-cache show php$v-common php$v-curl php$v-xml php$v-intl php$v-pgsql php$v-xsl 2>/dev/null | sed -n 's/^Depends: //p' | grep -oE 'php-cldn-[a-z0-9]+' | sed 's/php-cldn-//' | sort -u | tr '\n' ' ' > /tmp/cldn-ver/$v
    # (every PHP version: the private libssh2 is linked statically with its symbols hidden (its lib/static/, user
    # decision 2026-11-01), so a system libssh2 in the same process (loaded by the system libcurl) does not matter)
    if [ -n "$SSHL" ]; then echo -n "libssh2 " >> /tmp/cldn-ver/$v; fi
    echo "PHP $v uses private: $(cat /tmp/cldn-ver/$v)"; done
  DROP=""
  for l in $PHPL; do sf=/work/pecl/privlibs/$l/stands-for; [ -f $sf ] || continue
    priv=""; sys=""; for v in $VERS; do if grep -qw "$l" /tmp/cldn-ver/$v; then priv="$priv $v"; else sys="$sys $v"; fi; done
    for dp in $(cat $sf); do e=$(echo "$dp" | sed 's/[.+]/\\&/g'); grep -qE "(^|[ ,])$e( |,|$)" debian/control || continue
      # (no PHP version on the private copy: only the libmin.txt minimum is checked, against the system library)
      if [ -z "$priv" ]; then xm=$(awk -v s="$S" -v l="$l" '$1==s && $2==l {print $3}' /work/pecl/libmin.txt 2>/dev/null | head -1)
        sysv=$(apt-cache policy $dp 2>/dev/null | sed -n 's/^ *Candidate: //p'); [ "$sysv" = "(none)" ] && sysv=""
        if [ -n "$xm" ] && { [ -z "$sysv" ] || dpkg --compare-versions "$sysv" lt "$xm"; }; then DROP="$DROP $sys"; echo "system $dp ${sysv:-missing} < $xm: PHP$sys left out"; fi
        break; fi
      # (minimum version the source asks for, against the system package: PHP versions on the system library need it)
      minv=$(grep -oE "(^|[ ,])$e *\(>= *[^)]*\)" debian/control | head -1 | sed -E 's/.*>= *//; s/\)//')
      # (or the minimum its code really needs where the source does not declare it: libmin.txt, "<source> <lib> <version>")
      xm=$(awk -v s="$S" -v l="$l" '$1==s && $2==l {print $3}' /work/pecl/libmin.txt 2>/dev/null | head -1)
      [ -n "$xm" ] && { [ -z "$minv" ] || dpkg --compare-versions "$xm" gt "$minv"; } && minv=$xm
      sysv=$(apt-cache policy $dp 2>/dev/null | sed -n 's/^ *Candidate: //p'); [ "$sysv" = "(none)" ] && sysv=""
      if [ -n "$sys" ] && { [ -z "$sysv" ] || { [ -n "$minv" ] && dpkg --compare-versions "$sysv" lt "$minv"; }; }; then DROP="$DROP $sys"; echo "system $dp ${sysv:-missing} < ${minv:-any}: PHP$sys left out"; sys=""; fi
      # (both the system -dev package (without its minimum version) and the private one are build dependencies)
      for f in debian/control debian/control.in; do [ -f $f ] || continue
        # (its alternatives, e.g. "libcurl4-openssl-dev | libcurl-dev", are dropped: otherwise the private -dev package
        # would become an alternative of a virtual package the system one provides, and never be installed)
        if [ -n "$sys" ]; then sed -i -E "s/(^|[ ,])$e *\([^)]*\)/\1$dp/" $f; grep -q "php-cldn-$l-dev" $f || sed -i -E "s/(^|[ ,])$e( *\|[^,]*)?([ ,]|$)/\1$dp, php-cldn-$l-dev\3/" $f
        else sed -i -E "s/(^|[ ,])$e( *\([^)]*\))?( *\|[^,]*)?([ ,]|$)/\1php-cldn-$l-dev\4/" $f; fi; done
      CLDN_PHPLIBS="$CLDN_PHPLIBS $l"; [ -n "$sys" ] && CLDN_PHPLIBS_SPLIT=1
      TWEAKNOTE="$TWEAKNOTE Build-env: $l from the private php-cldn-$l for PHP$priv (as their PHP)${sys:+, from the system for PHP$sys (as theirs)}."
      break; done; done
  # (versions left out: as for MAPV, through X-PHP-Versions / the per-version binary packages)
  if [ -n "$DROP" ]; then KEEP=""; for v in $VERS; do echo " $DROP " | grep -q " $v " || KEEP="$KEEP $v"; done; KEEP=$(echo $KEEP)
    [ -n "$KEEP" ] || { echo "NO PHP VERSION LEFT"; exit 5; }
    export DH_PHP_VERSIONS_OVERRIDE="$KEEP"; MAPV="$KEEP"; TWEAKNOTE="$TWEAKNOTE Not built for PHP$DROP (their PHP uses a system library older than this extension requires)."
    if [ -f debian/control.in ]; then sed -i '/^X-PHP-Versions:/d' debian/control.in; sed -i "/^Source: /a X-PHP-Versions: $KEEP" debian/control.in; /usr/share/dh-php/gen-control -a
    else awk -v keep=" $KEEP " 'BEGIN{RS=""; ORS="\n\n"} { if (match($0, /(^|\n)Package: php[0-9]+\.[0-9]+-/)) { v=substr($0, RSTART, RLENGTH); sub(/.*Package: php/, "", v); sub(/-$/, "", v); if (index(keep, " " v " ") == 0) next } print }' debian/control > debian/control.cldn && mv debian/control.cldn debian/control; fi
    grep '^Package: ' debian/control | tr '\n' ' '; echo; fi
  if [ -n "$CLDN_PHPLIBS" ]; then
    mkdir -p /tmp/cldn-bin/real; RCC=${CC:-gcc}; RCXX=${CXX:-g++}
    printf '%s\n' "$CLDN_PHPLIBS" > /tmp/cldn-bin/libs
    # (the PHP version of the current build directory, and the private libraries its PHP uses among those of this source)
    cat > /tmp/cldn-bin/cldn-libs <<'EOF'
#!/bin/sh
v=$(pwd | sed -n 's#.*/build-\([0-9][0-9]*\.[0-9][0-9]*\).*#\1#p'); [ -n "$v" ] || exit 0
for l in $(cat /tmp/cldn-bin/libs); do grep -qw "$l" /tmp/cldn-ver/$v 2>/dev/null && echo $l; done
EOF
    cat > /tmp/cldn-bin/pkg-config <<'EOF'
#!/bin/sh
P=""; for l in $(/tmp/cldn-bin/cldn-libs); do P="$P:/usr/lib/php-cldn/$l/lib/pkgconfig"; done
# (the system libpq of old releases (e.g. wheezy's 9.1) ships no libpq.pc: one from its pg_config (installed with the
# build dependencies, so made at the first call), last in the search path, for the PHP versions on the system libpq)
if [ ! -f /tmp/cldn-pc-sys/libpq.pc ] && [ -x /usr/bin/pg_config ] && ! /usr/bin/pkg-config --exists libpq 2>/dev/null; then
  mkdir -p /tmp/cldn-pc-sys; printf 'Name: libpq\nDescription: PostgreSQL libpq library (system, from pg_config)\nVersion: %s\nLibs: -L%s -lpq\nCflags: -I%s\n' \
    "$(/usr/bin/pg_config --version | sed 's/^PostgreSQL //; s/[^0-9.].*//')" "$(/usr/bin/pg_config --libdir)" "$(/usr/bin/pg_config --includedir)" > /tmp/cldn-pc-sys/libpq.pc; fi
PKG_CONFIG_PATH="${P#:}${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}:/tmp/cldn-pc-sys" exec /usr/bin/pkg-config "$@"
EOF
    # (the real compilers: $CLDN_REAL_CC / $CLDN_REAL_CXX, also set by the newer-GCC step of build-pecl.sh)
    export CLDN_REAL_CC=$RCC CLDN_REAL_CXX=$RCXX
    for n in cc c++; do R='${CLDN_REAL_CC:-gcc}'; [ $n = c++ ] && R='${CLDN_REAL_CXX:-g++}'; cat > /tmp/cldn-bin/$n <<EOF
#!/bin/sh
X=""; L=""; for l in \$(/tmp/cldn-bin/cldn-libs); do X="\$X -I/usr/lib/php-cldn/\$l/include"
  # (a private library with a lib/static/ directory (only .a there) is linked statically from it, its symbols hidden,
  # with the libraries it needs itself (its .pc Libs); the others through the RPATH)
  if [ -d /usr/lib/php-cldn/\$l/lib/static ]; then D=""; for pc in /usr/lib/php-cldn/\$l/lib/pkgconfig/*.pc; do [ -f "\$pc" ] || continue
      D="\$D \$(PKG_CONFIG_PATH=/usr/lib/php-cldn/\$l/lib/pkgconfig /usr/bin/pkg-config --libs-only-l \$(basename \$pc .pc) 2>/dev/null)"; done
    L="\$L -L/usr/lib/php-cldn/\$l/lib/static -Wl,--exclude-libs,ALL -Wl,--no-as-needed \$D -Wl,--as-needed"
  else L="\$L -L/usr/lib/php-cldn/\$l/lib -Wl,-rpath,/usr/lib/php-cldn/\$l/lib"; fi; done
# (the private -L before the arguments: they win over a system -L the build passes)
case " \$* " in *" -shared "*) exec $R \$X \$L "\$@";; *) exec $R \$X "\$@";; esac
EOF
    done
    cat > /tmp/cldn-bin/xml2-config <<'EOF'
#!/bin/sh
/tmp/cldn-bin/cldn-libs | grep -qx libxml2 && exec /usr/lib/php-cldn/libxml2/bin/xml2-config "$@"; exec /usr/bin/xml2-config "$@"
EOF
    # (php-cldn-icu ships no icu-config: the same answers from its icu-*.pc)
    cat > /tmp/cldn-bin/icu-config <<'EOF'
#!/bin/sh
/tmp/cldn-bin/cldn-libs | grep -qx icu || exec /usr/bin/icu-config "$@"
PC="/usr/bin/pkg-config --define-variable=prefix=/usr/lib/php-cldn/icu"; export PKG_CONFIG_PATH=/usr/lib/php-cldn/icu/lib/pkgconfig
r=0; for a in "$@"; do case "$a" in
  --version) $PC --modversion icu-uc;; --prefix) echo /usr/lib/php-cldn/icu;; --cflags|--cxxflags) echo;;
  --cppflags|--cppflags-searchpath) $PC --cflags-only-I icu-uc;; --ldflags-searchpath) $PC --libs-only-L icu-uc;;
  --ldflags) $PC --libs icu-i18n icu-uc;; --ldflags-libsonly) $PC --libs-only-l icu-i18n icu-uc;; --ldflags-icuio) $PC --libs-only-l icu-io;;
  --ldflags-layout) $PC --libs-only-l icu-le;; --ldflags-system) echo -lpthread -lm;; *) r=1;;
esac; done; exit $r
EOF
    # (php-cldn-curl ships no curl-config: the same answers from its libcurl.pc, which records them)
    cat > /tmp/cldn-bin/curl-config <<'EOF'
#!/bin/sh
/tmp/cldn-bin/cldn-libs | grep -qx curl || exec /usr/bin/curl-config "$@"
PC="/usr/bin/pkg-config --define-variable=prefix=/usr/lib/php-cldn/curl /usr/lib/php-cldn/curl/lib/pkgconfig/libcurl.pc"
case "$1" in
  --version) echo "libcurl $($PC --modversion)";; --vernum) printf '%02x%02x%02x\n' $($PC --modversion | tr . ' ');;
  --cflags) $PC --cflags;; --libs) $PC --libs;; --static-libs) $PC --static --libs;; --prefix) echo /usr/lib/php-cldn/curl;;
  --features) $PC --variable=supported_features | tr -d '"' | tr ' ' '\n';; --protocols) $PC --variable=supported_protocols | tr -d '"' | tr ' ' '\n';;
  --checkfor) [ "$(printf '%s\n' "$2" "$($PC --modversion)" | sort -V | head -1)" = "$2" ];; --ca|--configure) echo;; *) exit 1;;
esac
EOF
    # (a libcurl "prefix" whose bin/curl-config is the wrapper, for configure options that take a curl directory)
    mkdir -p /tmp/cldn-curlroot/bin; ln -sf /tmp/cldn-bin/curl-config /tmp/cldn-curlroot/bin/curl-config
    chmod 755 /tmp/cldn-bin/*; export PATH="/tmp/cldn-bin:$PATH" CC=/tmp/cldn-bin/cc CXX=/tmp/cldn-bin/c++
    echo "per-version private libraries: $CLDN_PHPLIBS (split: ${CLDN_PHPLIBS_SPLIT:-no})"
  fi
fi
