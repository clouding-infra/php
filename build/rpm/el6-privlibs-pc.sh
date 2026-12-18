# Sourced in the throwaway EL6 build container after builddep, for PHP >= 7.4: build against the private libraries
# of this SCL (their .pc files carry the RPATH to /opt/remi/phpXY/root/usr/lib64)
PL=/opt/remi/php$V/root/usr/lib64
for pc in openssl libssl libcrypto libxml-2.0 libxslt libexslt libcurl zlib libpq sqlite3 libffi; do cp -f $PL/pkgconfig/$pc.pc /usr/lib64/pkgconfig/$pc.pc; done
echo "  el6: private libs for the build: openssl $(pkg-config --modversion openssl), libxml2 $(pkg-config --modversion libxml-2.0), libxslt $(pkg-config --modversion libxslt), libcurl $(pkg-config --modversion libcurl), zlib $(pkg-config --modversion zlib) (static), libpq $(pkg-config --modversion libpq), sqlite $(pkg-config --modversion sqlite3) (static)"
[ "$(pkg-config --modversion libffi)" = 3.1 ] && [ "$(pkg-config --modversion openssl)" = 1.1.1k ] && [ "$(pkg-config --modversion libxml-2.0)" = 2.9.7 ] && [ "$(pkg-config --modversion libcurl)" = 7.61.1 ] && [ "$(pkg-config --modversion zlib)" = 1.2.11 ] && [ "$(pkg-config --modversion libpq)" = 13.23 ] && [ "$(pkg-config --modversion sqlite3)" = 3.26.0 ] || { echo "  el6: private library versions not as expected"; exit 1; }
if [ "$V" -ge 74 ]; then   # PHP >= 7.4 ext/sodium: the private static libsodium 1.0.18 of php$V-cldn-libs (PHP 8.0 needs >= 1.0.15; for 7.4 its -devel also provides pkgconfig(libsodium))
  cp -f /opt/remi/php$V/root/usr/sodium-static/lib64/pkgconfig/libsodium.pc /usr/lib64/pkgconfig/libsodium.pc
  [ "$(pkg-config --modversion libsodium)" = 1.0.18 ] || { echo "  el6: private libsodium not found"; exit 1; }; echo "  el6: libsodium $(pkg-config --modversion libsodium) (static)"
fi
# EL6's krb5 1.10 / cyrus-sasl 2.1.23 ship no .pc files: generate them from krb5-config and the installed library
KV=$(krb5-config --version | awk '{print $NF}')
printf 'prefix=/usr\nlibdir=/usr/lib64\nincludedir=/usr/include\n\nName: krb5\nDescription: MIT Kerberos (generated for the php-repos.clouding.io build)\nVersion: %s\nLibs: %s\nCflags: %s\n' "$KV" "$(krb5-config --libs krb5)" "$(krb5-config --cflags krb5)" > /usr/lib64/pkgconfig/krb5.pc
printf 'prefix=/usr\nlibdir=/usr/lib64\nincludedir=/usr/include\n\nName: krb5-gssapi\nDescription: MIT Kerberos GSSAPI (generated for the php-repos.clouding.io build)\nVersion: %s\nRequires: krb5\nLibs: %s\nCflags: %s\n' "$KV" "$(krb5-config --libs gssapi)" "$(krb5-config --cflags gssapi)" > /usr/lib64/pkgconfig/krb5-gssapi.pc
SV=$(rpm -q --qf '%{VERSION}' cyrus-sasl-devel)
printf 'prefix=/usr\nexec_prefix=${prefix}\nlibdir=${exec_prefix}/lib64\nincludedir=${prefix}/include\n\nName: libsasl2\nDescription: Cyrus SASL (generated for the php-repos.clouding.io build)\nVersion: %s\nLibs: -L${libdir} -lsasl2\nCflags: -I${includedir}\n' "$SV" > /usr/lib64/pkgconfig/libsasl2.pc
echo "  el6: generated krb5 $(pkg-config --modversion krb5), krb5-gssapi $(pkg-config --modversion krb5-gssapi), libsasl2 $(pkg-config --modversion libsasl2)"
[ -n "$(pkg-config --modversion krb5)" ] && [ -n "$(pkg-config --modversion libsasl2)" ] || exit 1
# PHP 8.0-8.3 pgsql/pdo_pgsql locate libpq with pg_config (EL6's /usr/bin/pg_config is PostgreSQL 8.4 and PHP needs
# >= 9.1): a pg_config for the private libpq 13.23 of this SCL, ahead in PATH (build container only)
PR=/opt/remi/php$V/root/usr
cat > /usr/local/bin/pg_config <<PGC
#!/bin/sh
# build container only (php-repos.clouding.io): pg_config of the private libpq 13.23 in $PR
for a in "\$@"; do
  case "\$a" in
    --version) echo "PostgreSQL 13.23";;
    --includedir|--pkgincludedir) echo "$PR/include/pgsql";;
    --includedir-server) echo "$PR/include/pgsql/server";;
    --libdir|--pkglibdir) echo "$PR/lib64";;
    --bindir) echo "/usr/local/bin";;
    --cppflags) echo "-I$PR/include/pgsql";;
    --ldflags) echo "-L$PR/lib64 -Wl,-rpath,$PR/lib64";;
    --libs) echo "-lpq";;
    *) echo "pg_config (php-repos build wrapper): unsupported option \$a" >&2; exit 1;;
  esac
done
PGC
chmod +x /usr/local/bin/pg_config; hash -r; echo "  el6: pg_config $(command -v pg_config): $(pg_config --version), libdir $(pg_config --libdir)"
[ "$(pg_config --version)" = "PostgreSQL 13.23" ] && [ -f "$PR/include/pgsql/libpq-fe.h" ] || exit 1
