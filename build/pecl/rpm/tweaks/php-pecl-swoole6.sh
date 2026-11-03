# php-pecl-swoole6: its coroutine ODBC driver is configured with --with-swoole-odbc=unixodbc,/usr (headers and library
# from /usr); the build dependency pkgconfig(odbc) does not exist on EL6 / EL7, whose unixODBC-devel has no odbc.pc:
# the build dependency is unixODBC-devel there
if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then
  sed -i -E 's/^BuildRequires:([[:space:]]+)pkgconfig\(odbc\).*/BuildRequires:\1unixODBC-devel/' $S; grep -n 'unixODBC-devel' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: ODBC build dependency unixODBC-devel (no pkgconfig(odbc) there)"; fi
# (EL6 / EL7, user decision 2026-11-02 (5a): built without the drivers these releases cannot provide: Firebird (no
# firebird-devel / libfbclient there))
if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then
  sed -i -E 's/^%bcond_without([[:space:]]+)firebird/%bcond_with\1firebird/' $S; grep -n 'bcond_with.*firebird' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: built without the Firebird driver (no firebird-devel on EL$EL)"; fi
# (EL6 / EL7, same decision: without c-ares either: their c-ares (1.10 / 1.7) is older than swoole's c-ares code needs
# (dns.cc does not compile against it); swoole then uses its own asynchronous DNS resolver)
if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then
  sed -i -E 's/^%bcond_without([[:space:]]+)cares/%bcond_with\1cares/' $S; grep -n 'bcond_with.*cares' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: built without c-ares (EL$EL's c-ares is too old; swoole's own DNS resolver is used)"; fi
# (EL6: glibc 2.12's <inttypes.h> / <stdint.h> define PRId64 & co. (used by PHP's zend_long.h) and the limit / constant
# macros for C++ only with __STDC_FORMAT_MACROS / __STDC_LIMIT_MACROS / __STDC_CONSTANT_MACROS: compiled with them)
if [ "$EL" = 6 ]; then CLDN_OPTX="${CLDN_OPTX:+$CLDN_OPTX }-D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -D__STDC_CONSTANT_MACROS"; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: compiled with -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -D__STDC_CONSTANT_MACROS (glibc 2.12 C++ inttypes)"; fi
