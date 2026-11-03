# php-uopz (7.1.1, PHP 8.0 - 8.5): uopz.c calls zend_exception_get_default(), which PHP 8.5 removed (zend_ce_exception
# is the same class entry): the PHP 8.5 module failed to load. Our patch: for PHP >= 8.5, zend_ce_exception
. /work/pecl/tweaks/_cldnpatch.inc
cldn_patch '*/uopz.c' cldn-php85-exception-default.patch "PHP >= 8.5: zend_exception_get_default() is zend_ce_exception (uopz.c; the PHP 8.5 module failed to load)" '
import sys
p = sys.argv[1]; s = open(p).read()
if "zend_exception_get_default()" not in s: sys.exit(0)
fix = """
#if PHP_VERSION_ID >= 80500 && !defined(zend_exception_get_default)
/* (php-repos.clouding.io) removed in PHP 8.5: the default exception class entry */
# define zend_exception_get_default() zend_ce_exception
#endif
"""
lines = s.split("\n"); last = max(i for i, l in enumerate(lines[:80]) if l.startswith("#include"))
lines.insert(last + 1, fix); open(p, "w").write("\n".join(lines))
'
