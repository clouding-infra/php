# php-pecl-redis6 (6.3), PHP < 8.0: library.c calls ZEND_UNREACHABLE(), a macro of the PHP >= 8.0 headers only; with
# PHP 7.4 it compiles as an implicit function call and the module fails to load (undefined symbol ZEND_UNREACHABLE).
# Our change (documented, %prep): a fallback definition at the top of library.c, as PHP 8 defines it (ZEND_ASSUME(0)),
# for PHP < 8.0 only
if [ "$V" -lt 80 ]; then
  cat > /tmp/cldn-redis6-prep <<'PREP'
# (php-repos.clouding.io, PHP < 8.0: ZEND_UNREACHABLE() fallback, as in the PHP >= 8.0 headers)
for f in $(find . -name library.c); do sed -i '1i #ifndef ZEND_UNREACHABLE\n# define ZEND_UNREACHABLE() ZEND_ASSUME(0)\n#endif' $f; head -3 $f; done
PREP
  # (after the first %setup / %forgesetup / %autosetup line of %prep)
  sed -i -E '0,/^%(setup|forgesetup|autosetup)/{/^%(setup|forgesetup|autosetup)/r /tmp/cldn-redis6-prep
}' $S; grep -n -A3 -E '^%(setup|forgesetup|autosetup)' $S | head -5
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- PHP < 8.0: ZEND_UNREACHABLE() fallback definition (ZEND_ASSUME(0)) added to library.c (phpredis 6.3 uses the PHP 8 macro)"; fi
