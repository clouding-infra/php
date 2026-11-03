# php-pecl-decimal: where this release uses our private php-cldn-mpdecimal (EL6: mpdecimal-devel missing, see
# el67-libs.inc), config.m4 (which searches only the default paths) is pointed at it
if ls /cldnlocal/php-cldn-mpdecimal-devel-[0-9]*.rpm >/dev/null 2>&1; then
  sed -i 's#--with-php-config=#--with-libmpdec-path=/usr/lib64/php-cldn/mpdecimal --with-php-config=#' $S; grep -n 'libmpdec-path' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: configured with --with-libmpdec-path=/usr/lib64/php-cldn/mpdecimal (private php-cldn-mpdecimal)"; fi
