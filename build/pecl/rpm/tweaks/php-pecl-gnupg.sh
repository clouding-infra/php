# php-pecl-gnupg: where this release uses our private php-cldn-gpgme (EL6: gpgme 1.1.8 < 1.3, see el67-libs.inc),
# config.m4 (which searches only the default paths) is pointed at it
if ls /cldnlocal/php-cldn-gpgme-devel-[0-9]*.rpm >/dev/null 2>&1; then
  sed -i -E 's#--with-php-config=#--with-gnupg=/usr/lib64/php-cldn/gpgme --with-php-config=#' $S; grep -n 'php-cldn/gpgme' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: configured with --with-gnupg=/usr/lib64/php-cldn/gpgme (private php-cldn-gpgme)"; fi
