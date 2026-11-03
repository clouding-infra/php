# (included by the php-pecl-http tweaks) pecl_http finds libcurl through curl-config only. Where this release's PHP
# builds use the private curl (php-cldn-curl) for some PHP versions, phplibs.inc chose curl per PHP version and its
# curl-config wrapper (under /tmp/cldn-curlroot/bin) answers for the PHP version being built: the private curl's values
# (from its libcurl.pc; php-cldn-curl ships no curl-config) or the system curl-config. The RPATH of the private
# libraries is added by the compiler wrapper of phplibs.inc (pecl_http's own link line drops LDFLAGS and LIBS).
if echo " $CLDN_PHPLIBS " | grep -q ' curl '; then
  cldn_configure_arg "--with-http-libcurl-dir=/tmp/cldn-curlroot" "curl per PHP version, as its PHP: private php-cldn-curl or the system curl"
fi
