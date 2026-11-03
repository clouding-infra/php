# php-propro (2.1.0, PHP 8.0 - 8.2): src/php_propro_api.c uses convert_to_explicit_type_ex(), a macro PHP 8.1 removed:
# the PHP 8.1 / 8.2 modules failed to load ("undefined symbol: convert_to_explicit_type_ex"). Our patch: for PHP >= 8.1,
# the same conversion as PHP 8.0's macro
. /work/pecl/tweaks/_cldnpatch.inc
cldn_patch '*/src/php_propro_api.c' cldn-php81-convert-to-explicit-type.patch "PHP >= 8.1: convert_to_explicit_type_ex() as PHP 8.0 had it (php_propro_api.c; the PHP 8.1/8.2 modules failed to load)" '
import sys
p = sys.argv[1]; s = open(p).read()
if "convert_to_explicit_type_ex(return_value, type)" not in s: sys.exit(0)
fix = """
#if PHP_VERSION_ID >= 80100 && !defined(convert_to_explicit_type_ex)
/* (php-repos.clouding.io) removed in PHP 8.1: the same conversion as PHP 8.0 macro */
static void cldn_convert_to_explicit_type(zval *pzv, int type)
{
	switch (type) {
		case IS_NULL: convert_to_null(pzv); break;
		case IS_LONG: convert_to_long(pzv); break;
		case IS_DOUBLE: convert_to_double(pzv); break;
		case _IS_BOOL: case IS_TRUE: case IS_FALSE: convert_to_boolean(pzv); break;
		case IS_ARRAY: convert_to_array(pzv); break;
		case IS_OBJECT: convert_to_object(pzv); break;
		case IS_STRING: convert_to_string(pzv); break;
		default: break;
	}
}
# define convert_to_explicit_type_ex(pzv, type) do { if (Z_TYPE_P(pzv) != (type)) cldn_convert_to_explicit_type((pzv), (type)); } while (0)
#endif
"""
lines = s.split("\n"); last = max(i for i, l in enumerate(lines[:80]) if l.startswith("#include"))
lines.insert(last + 1, fix); open(p, "w").write("\n".join(lines))
'
