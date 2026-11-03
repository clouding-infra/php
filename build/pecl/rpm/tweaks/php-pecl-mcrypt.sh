# php-pecl-mcrypt: where this release uses our private php-cldn-mcrypt (no libmcrypt in the distribution, see
# privlibs-hook.inc), configure (whose --with-mcrypt searches only the default paths for mcrypt.h) is pointed at it
if ls /cldnlocal/php-cldn-mcrypt-devel-[0-9]*.rpm >/dev/null 2>&1; then
  sed -i -E 's#--with-mcrypt([[:space:]]|$)#--with-mcrypt=/usr/lib64/php-cldn/mcrypt\1#' $S; grep -n 'php-cldn/mcrypt' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: configured with --with-mcrypt=/usr/lib64/php-cldn/mcrypt (private php-cldn-mcrypt)"; fi
