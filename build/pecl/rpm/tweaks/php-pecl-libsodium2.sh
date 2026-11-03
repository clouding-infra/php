# php-pecl-libsodium*: where this release uses our private php-cldn-libsodium (EL6: no libsodium >= 1.0.8, see
# el67-libs.inc), config.m4 (which searches only the default paths) is pointed at it
if ls /cldnlocal/php-cldn-libsodium-devel-[0-9]*.rpm >/dev/null 2>&1; then
  sed -i -E 's#--with-php-config=#--with-libsodium=/usr/lib64/php-cldn/libsodium --with-sodium=/usr/lib64/php-cldn/libsodium --with-php-config=#' $S; grep -n 'php-cldn/libsodium' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: configured with --with-libsodium=/usr/lib64/php-cldn/libsodium (private php-cldn-libsodium)"; fi
