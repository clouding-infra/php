# php-ssh2*: libssh2 per PHP version (phplibs.inc): where every PHP version of this source uses the private
# php-cldn-libssh2 (its system libssh2 is older than 1.6: no libssh2_userauth_publickey_frommemory), config.m4 (which
# searches only /usr/local and /usr) is pointed at it; with a split (Debian 7 wheezy: the system libcurl loads the
# system libssh2) configure finds the system one and the compiler wrapper gives the private one to its PHP versions
if echo " $CLDN_PHPLIBS " | grep -q ' libssh2 ' && [ -z "$CLDN_PHPLIBS_SPLIT" ]; then cldn_configure_arg "--with-ssh2=/usr/lib/php-cldn/libssh2" "private php-cldn-libssh2"; fi
