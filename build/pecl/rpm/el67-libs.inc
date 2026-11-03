# (sourced by build-pecl-rpm.sh on EL6/EL7, in the build container, with the spec in $S and the collection in $V)
# build-env (documented): EL6/EL7's own curl, libxml2, libpq, sqlite and OpenSSL are older than current extensions need.
# As the PHP packages of the collection do, the extension uses the collection's private libraries (phpXY-cldn-libs,
# under /opt/remi/phpXY/root/usr) and, on EL7, EPEL's OpenSSL 1.1 (openssl11), which our EL7 PHP links too.
D=/opt/remi/php$V/root/usr; PCX=""
# (also where the spec does not name them: e.g. libxml2 reached through php-devel, found by configure with pkg-config)
if ls /cldnlocal/php$V-cldn-libs-devel-*.rpm >/dev/null 2>&1; then
  sed -i '0,/^BuildRequires:/s//BuildRequires: php'$V'-cldn-libs-devel\nBuildRequires:/' $S
  # (the version of those system packages no longer matters: their minimum versions are dropped; on EL6 the OpenSSL
  # requirement is satisfied by php$V-cldn-libs-devel itself)
  sed -i -E '/^BuildRequires:/s/((libcurl|curl|libxml2|libpq|postgresql|sqlite)-devel|pkgconfig\((libcurl|libxml-2.0|libpq|sqlite3)\)) *[<>=]+ *[0-9:.]+/\1/g' $S
  if [ "$EL" = 6 ]; then sed -i -E '/^BuildRequires:/s/(openssl-devel|pkgconfig\((openssl|libssl|libcrypto)\))( *[<>=]+ *[0-9:.]+)?/php'$V'-cldn-libs-devel/g' $S
    # (and libpq: EL6's postgresql-devel 8.4 would be found first by configure scripts that look in /usr)
    sed -i -E '/^BuildRequires:/s/(postgresql-devel|libpq-devel|pkgconfig\(libpq\))( *[<>=]+ *[0-9:.]+)?/php'$V'-cldn-libs-devel/g' $S; fi
  PCX="$D/lib64/pkgconfig"; export CPPFLAGS="${CPPFLAGS:+$CPPFLAGS }-I$D/include" LDFLAGS="${LDFLAGS:+$LDFLAGS }-L$D/lib64 -Wl,-rpath,$D/lib64"
  # (the libraries of php$V-cldn-libs that it does not advertise (e.g. libpq.so.5): an explicit Requires on it, their
  # automatic soname requirements dropped, as for our private libraries)
  CL=$(ls /cldnlocal/php$V-cldn-libs-[0-9]*.x86_64.rpm | head -1)
  NP=$(comm -23 <(rpm -qpl $CL | sed -n -E 's#.*/(lib[^/]*\.so\.[0-9]+)$#\1#p' | sort -u) <(rpm -qp --provides $CL | sed -n -E 's/^(lib[^(]*\.so\.[0-9]+)\(.*/\1/p' | sort -u) | tr '\n' ' ')
  [ -n "$NP" ] && { echo "php$V-cldn-libs sonames not advertised: $NP"; ${PY:-python} /work/pecl/rpm/privlib-requires.py $S php$V-cldn-libs $NP; }
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: curl/libxml2/libpq/sqlite from php$V-cldn-libs (as the PHP packages of the collection)"
fi
if [ "$EL" = 7 ] && grep -qE '^BuildRequires:.*(openssl-devel|pkgconfig\((openssl|libssl|libcrypto)\))' $S; then
  sed -i -E 's/^(BuildRequires:.*)openssl-devel( *[<>=]+ *[0-9:.]+)?/\1openssl11-devel/; s/^(BuildRequires:.*)pkgconfig\((openssl|libssl|libcrypto)\)( *[<>=]+ *[0-9:.]+)?/\1openssl11-devel/' $S
  # (written once openssl11-devel is installed: build-pecl-rpm.sh runs /tmp/cldn-pc/mk-*.sh after the build dependencies)
  mkdir -p /tmp/cldn-pc; printf '#!/bin/sh\nfor p in openssl libssl libcrypto; do sed "s/^Name: .*/Name: $p/" /usr/lib64/pkgconfig/openssl11.pc > /tmp/cldn-pc/$p.pc; done\n' > /tmp/cldn-pc/mk-ssl11.sh; chmod 755 /tmp/cldn-pc/mk-ssl11.sh
  PCX="/tmp/cldn-pc${PCX:+:$PCX}"; export CPPFLAGS="${CPPFLAGS:+$CPPFLAGS }-I/usr/include/openssl11" LDFLAGS="${LDFLAGS:+$LDFLAGS }-L/usr/lib64/openssl11"
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL7 build-env: OpenSSL 1.1 from EPEL's openssl11 (as our EL7 PHP packages)"
fi
# (EL6: Remi's private libraries that need OpenSSL are built once per collection (phpXY-remi-<lib>, under
# /opt/remi/<lib>-phpXY, against phpXY-cldn-libs, rpm/build-lib-srpm.sh): the spec uses this collection's copy)
if [ "$EL" = 6 ]; then for f in /cldnlocal/php$V-remi-*-devel-[0-9]*.rpm; do [ -f "$f" ] || continue
  l=$(rpm -qp --qf '%{name}' $f 2>/dev/null | sed -E "s/^php$V-remi-//; s/-devel$//")
  # (both ways Remi's specs write it: %{vendeur}-<lib> and %{?vendeur:%{vendeur}-}<lib>, likewise for /opt/...)
  grep -qE "%\{vendeur\}-$l|/opt/%\{vendeur\}/$l|%\{\?vendeur:%\{vendeur\}-\}$l|/opt/%\{\?vendeur:%\{vendeur\}/\}$l" $S || continue
  sed -i -E "s/%\{vendeur\}-$l([^a-z0-9_]|$)/php$V-%{vendeur}-$l\1/g; s#/opt/%\{vendeur\}/$l([^a-z0-9_]|$)#/opt/%{vendeur}/$l-php$V\1#g" $S
  sed -i -E "s/%\{\?vendeur:%\{vendeur\}-\}$l([^a-z0-9_]|$)/php$V-%{?vendeur:%{vendeur}-}$l\1/g; s#/opt/%\{\?vendeur:%\{vendeur\}/\}$l([^a-z0-9_]|$)#/opt/%{?vendeur:%{vendeur}/}$l-php$V\1#g" $S
  grep -nE "php$V-%\{\??vendeur|$l-php$V" $S | head -4
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: $l from php$V-remi-$l (built against this collection's OpenSSL, php$V-cldn-libs)"; done; fi
. /work/pecl/rpm/privlibs-hook.inc
# (EL6: cyrus-sasl-devel 2.1.23 and krb5-devel 1.10 ship no pkg-config files: the -devel packages are asked for by name
# and equivalent .pc files (from their headers / krb5-config) are put on PKG_CONFIG_PATH, build container only)
if [ "$EL" = 6 ] && grep -qE '^BuildRequires:.*pkgconfig\((libsasl2|krb5|krb5-gssapi)\)' $S; then
  sed -i -E '/^BuildRequires:/{s/pkgconfig\(libsasl2\)( *[<>=]+ *[0-9:.]+)?/cyrus-sasl-devel/g; s/pkgconfig\(krb5(-gssapi)?\)( *[<>=]+ *[0-9:.]+)?/krb5-devel/g}' $S
  mkdir -p /tmp/cldn-pc; printf 'Name: libsasl2\nDescription: Cyrus SASL (EL6 cyrus-sasl-devel)\nVersion: 2.1.23\nLibs: -lsasl2\nCflags:\n' > /tmp/cldn-pc/libsasl2.pc
  printf '#!/bin/sh\n# (run once krb5-devel is installed: krb5.pc / krb5-gssapi.pc from krb5-config)\nfor p in krb5 krb5-gssapi; do a=krb5; [ $p = krb5-gssapi ] && a=gssapi; printf "Name: %%s\\nDescription: Kerberos 5 (EL6 krb5-devel)\\nVersion: %%s\\nLibs: %%s\\nCflags: %%s\\n" $p "$(krb5-config --version | sed "s/.* //")" "$(krb5-config --libs $a)" "$(krb5-config --cflags $a)" > /tmp/cldn-pc/$p.pc; done\n' > /tmp/cldn-pc/mk-krb5.sh; chmod 755 /tmp/cldn-pc/mk-krb5.sh
  PCX="/tmp/cldn-pc${PCX:+:$PCX}"; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: cyrus-sasl-devel / krb5-devel by name, their pkg-config files generated (EL6 ships none)"
fi
[ -z "$PCX" ] || export PKG_CONFIG_PATH="$PCX${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
