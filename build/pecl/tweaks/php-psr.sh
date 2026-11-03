# php-psr (1.2.0): Sury builds it for PHP >= 7.3 only, but builds php7.2-phalcon4, which needs it (it does not load
# without psr): built for PHP 7.2 too, where this release has it (the extension only declares the PSR interfaces)
if [ -x /usr/bin/php7.2 ] || ls /usr/include/php/20170718 >/dev/null 2>&1; then
  case " $DH_PHP_VERSIONS_OVERRIDE " in *" 7.2 "*) ;; *)
    export DH_PHP_VERSIONS_OVERRIDE="7.2 $DH_PHP_VERSIONS_OVERRIDE"
    if [ -f debian/control.in ]; then sed -i "s/^X-PHP-Versions: .*/X-PHP-Versions: $DH_PHP_VERSIONS_OVERRIDE/" debian/control.in; /usr/share/dh-php/gen-control -a; fi
    grep '^Package: php7.2' debian/control
    TWEAKNOTE="$TWEAKNOTE Also built for PHP 7.2 (Sury: 7.3 and later), for php7.2-phalcon4, which needs it.";; esac; fi
# (psr 1.2.0 calls zend_register_class_alias_ex() with the PHP >= 7.3 "persistent" argument: our patch, for PHP < 7.3,
# drops it, as PHP 7.2's function has no such argument; the macro calls the function itself, not expanded again)
. /work/pecl/tweaks/_cldnpatch.inc
cldn_patch '*/psr_private.h' cldn-php72-class-alias.patch "PHP < 7.3: zend_register_class_alias_ex() without the persistent argument (psr_private.h; built for PHP 7.2)" '
import sys
p = sys.argv[1]; s = open(p).read()
if "cldn" in s: sys.exit(0)
fix = """#if PHP_VERSION_ID < 70300
/* (php-repos.clouding.io) PHP 7.2: zend_register_class_alias_ex(name, len, ce) has no persistent argument */
# define zend_register_class_alias_ex(name, len, ce, persistent) zend_register_class_alias_ex(name, len, ce)
#endif
"""
open(p, "w").write(fix + s)
'
