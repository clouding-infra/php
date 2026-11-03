# php-zstd (0.10): the APCu serializer needs PHP 7 (BuildRequires php-devel > 7); the spec says "To build with PHP 5.x
# use --without apcu", as Remi builds it for PHP 5.6: the apcu option is turned off for PHP < 7
if [ "$V" -lt 70 ] && grep -q '^%bcond_without apcu' $S; then
  sed -i -E 's/^%bcond_without apcu/%bcond_with apcu/' $S; grep -n '^%bcond_with apcu' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: built --without apcu (PHP 5.x, as the spec says; the APCu serializer needs PHP 7)"; fi
