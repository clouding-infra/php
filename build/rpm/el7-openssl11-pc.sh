# Sourced inside the throwaway EL7 build container: make pkg-config's openssl/libssl/libcrypto resolve to EPEL's
# OpenSSL 1.1.1 (openssl11-devel) only. Its own *11.pc files list -I/usr/include before -I/usr/include/openssl11,
# which would still pick EL7's 1.0.2 headers; these generated files point at the 1.1.1 headers and libraries only.
yum -y -q install openssl11-devel
OV=$(pkg-config --modversion openssl11)
mk() { printf 'prefix=/usr\nlibdir=/usr/lib64/openssl11\nincludedir=/usr/include/openssl11\n\nName: %s\nDescription: OpenSSL %s via EPEL openssl11 (generated for the php-repos.clouding.io build)\nVersion: %s\n%sLibs: -L${libdir} %s\nCflags: -I${includedir}\n' "$1" "$1" "$OV" "$3" "$2" > /usr/lib64/pkgconfig/$1.pc; }
mk libcrypto -lcrypto ''
mk libssl -lssl 'Requires.private: libcrypto\n'
mk openssl '-lssl -lcrypto' ''
echo "  el7: pkg-config openssl -> $(pkg-config --modversion openssl) $(pkg-config --cflags --libs openssl)"
[ "$(pkg-config --modversion openssl)" = "$OV" ]
