# php-oauth (2.x): provider.c calls php_mt_rand_range(), a PHP >= 7.1 function: the PHP 7.0 module fails to load
# ("undefined symbol: php_mt_rand_range"). Our patch (debian/patches/cldn-php70-mt-rand-range.patch, applied with the
# others): for PHP < 7.1 only, the same function from PHP 7.0's php_mt_rand(), seeded as PHP's mt_rand() does.
f=$(grep -l 'php_mt_rand_range' */provider.c provider.c 2>/dev/null | head -1)
if [ -n "$f" ] && ! grep -q 'cldn_mt_rand_range' "$f"; then
  mkdir -p /tmp/cldn-oauth/a/$(dirname $f) /tmp/cldn-oauth/b/$(dirname $f); cp "$f" /tmp/cldn-oauth/a/$f; cp "$f" /tmp/cldn-oauth/b/$f
  $(command -v python3 || command -v python) - /tmp/cldn-oauth/b/$f <<'PY'
import sys
p = sys.argv[1]; s = open(p).read()
fix = '''
#if PHP_VERSION_ID < 70100
/* (php-repos.clouding.io) php_mt_rand_range() exists from PHP 7.1: the same for PHP 7.0, from php_mt_rand(),
   seeded as PHP's mt_rand() does */
#include "ext/standard/basic_functions.h"
static zend_long cldn_mt_rand_range(zend_long min, zend_long max)
{
	if (!BG(mt_rand_is_seeded)) {
		php_mt_srand(GENERATE_SEED());
	}
	return min + (zend_long)(php_mt_rand() % (zend_ulong)(max - min + 1));
}
#define php_mt_rand_range cldn_mt_rand_range
#endif
'''
i = s.index('\n', s.index('#include "php_oauth.h"')) + 1
open(p, 'w').write(s[:i] + fix + s[i:])
PY
  mkdir -p debian/patches; P=debian/patches/cldn-php70-mt-rand-range.patch
  { printf '%s\n' 'Description: PHP 7.0: php_mt_rand_range() fallback (php-repos.clouding.io)' \
      ' provider.c calls php_mt_rand_range(), which PHP has only from 7.1: the PHP 7.0 module failed to load' \
      ' ("undefined symbol: php_mt_rand_range"). For PHP < 7.1 only, the same function from php_mt_rand().' \
      'Author: clouding.io <soporte@clouding.io>' '---'
    (cd /tmp/cldn-oauth && diff -u a/$f b/$f) || true; } > $P
  echo cldn-php70-mt-rand-range.patch >> debian/patches/series; grep -c cldn_mt_rand_range $P
  TWEAKNOTE="$TWEAKNOTE Our patch: php_mt_rand_range() fallback for PHP 7.0 (provider.c; the PHP 7.0 module failed to load)."
fi
