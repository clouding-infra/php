# php-pecl-pq, EL6/EL7: config.m4 finds libpq through <dir>/bin/pg_config (--with-pq=<dir>); where the collection has
# its private libraries (phpXY-cldn-libs, with libpq, but no pg_config), <dir> is a tree in this build container only:
# a pg_config answering for that libpq (its include/pgsql and lib64 directories, its version from libpq.pc), as the
# collection's PHP pgsql extension uses it (EL6: postgresql-devel 8.4 is too old)
if { [ "$EL" = 6 ] || [ "$EL" = 7 ]; } && ls /cldnlocal/php$V-cldn-libs-devel-*.rpm >/dev/null 2>&1; then
  Q=/tmp/cldn-pq; D=/opt/remi/php$V/root/usr; mkdir -p $Q/bin; ln -sfn $D/include $Q/include; ln -sfn $D/lib64 $Q/lib
  cat > $Q/bin/pg_config <<EOF
#!/bin/sh
for a in "\$@"; do case "\$a" in
  --includedir|--pkgincludedir) echo $D/include/pgsql;; --includedir-server) echo $D/include/pgsql/pgsql/server;; --libdir|--pkglibdir) echo $D/lib64;;
  --bindir) echo $Q/bin;; --version) echo "PostgreSQL \$(sed -n 's/^Version: //p' $D/lib64/pkgconfig/libpq.pc)";;
  --cflags|--cppflags|--ldflags|--libs) echo;; *) exit 1;; esac; done
EOF
  chmod 755 $Q/bin/pg_config
  sed -i -E "s#--with-pq( |\\\\|$)#--with-pq=$Q\1#; s#--with-pq=%\{_prefix\}#--with-pq=$Q#" $S
  grep -q -- "--with-pq=$Q" $S || sed -i "s#--with-php-config=#--with-pq=$Q --with-php-config=#" $S; grep -n -- '--with-pq' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: libpq of php$V-cldn-libs (--with-pq: a pg_config for it in the build container)"
# (EL6 PHP 5.6 - 7.3, without collection libraries: our private static libpq 13, php-cldn-libpq (user decision
# 2026-11-02), linked statically with its symbols hidden; its pg_config the same way, its libdir lib/static/; the
# libraries the static libpq needs (EL6's OpenSSL, as these PHP versions, and Kerberos) after it)
elif [ "$EL" = 6 ] && ls /cldnlocal/php-cldn-libpq-devel-[0-9]*.rpm >/dev/null 2>&1; then
  Q=/tmp/cldn-pq; D=/usr/lib64/php-cldn/libpq; mkdir -p $Q/bin; ln -sfn $D/include $Q/include; ln -sfn $D/lib/static $Q/lib
  cat > $Q/bin/pg_config <<EOF
#!/bin/sh
for a in "\$@"; do case "\$a" in
  --includedir|--pkgincludedir) echo $D/include;; --includedir-server) echo $D/include/server;; --libdir|--pkglibdir) echo $D/lib/static;;
  --bindir) echo $Q/bin;; --version) echo "PostgreSQL \$(sed -n 's/^Version: //p' $D/lib/pkgconfig/libpq.pc)";;
  --cflags|--cppflags|--ldflags|--libs) echo;; *) exit 1;; esac; done
EOF
  chmod 755 $Q/bin/pg_config
  sed -i -E 's/^(BuildRequires:[[:space:]]+)(libpq|postgresql)-devel( *[<>=]+ *[0-9.]+)?/\1php-cldn-libpq-devel/' $S
  sed -i -E "s#--with-pq( |\\\\|$)#--with-pq=$Q\1#; s#--with-pq=%\{_prefix\}#--with-pq=$Q#" $S
  grep -q -- "--with-pq=$Q" $S || sed -i "s#--with-php-config=#--with-pq=$Q --with-php-config=#" $S; grep -nE -- '--with-pq|php-cldn-libpq' $S | head -3
  # (in LDFLAGS, which the extension's link takes, unlike LIBS; EL6's linker has no --as-needed by default)
  export LDFLAGS="${LDFLAGS:+$LDFLAGS }-Wl,--exclude-libs,ALL -lssl -lcrypto -lgssapi_krb5"
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: our private static libpq 13 (php-cldn-libpq, symbols hidden; EL6's postgresql-devel 8.4 is too old)"; fi
