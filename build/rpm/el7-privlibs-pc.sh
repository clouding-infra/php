# Sourced in the throwaway EL7 build container after builddep, for PHP >= 8.4: build against the private
# libxml2/libxslt/libcurl of this SCL (their .pc files carry the RPATH to /opt/remi/phpXY/root/usr/lib64) and the
# private static zlib 1.2.11 (linked in with its symbols hidden).
PL=/opt/remi/php$V/root/usr/lib64
for pc in libxml-2.0 libxslt libexslt libcurl zlib libpq sqlite3; do cp -f $PL/pkgconfig/$pc.pc /usr/lib64/pkgconfig/$pc.pc; done
echo "  el7: private libs for the build: libxml2 $(pkg-config --modversion libxml-2.0), libxslt $(pkg-config --modversion libxslt), libcurl $(pkg-config --modversion libcurl), zlib $(pkg-config --modversion zlib) (static), libpq $(pkg-config --modversion libpq)"
[ "$(pkg-config --modversion libxml-2.0)" = 2.9.7 ] && [ "$(pkg-config --modversion libcurl)" = 7.61.1 ] && [ "$(pkg-config --modversion zlib)" = 1.2.11 ] && [ "$(pkg-config --modversion libpq)" = 13.23 ] && [ "$(pkg-config --modversion sqlite3)" = 3.26.0 ]
