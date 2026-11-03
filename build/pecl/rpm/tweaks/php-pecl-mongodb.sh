# php-pecl-mongodb <= 1.20, EL6: the bundled libbson uses C11's aligned_alloc() when compiled as C11 (devtoolset-9's
# default), which glibc 2.12 does not have (the module fails to load: undefined symbol aligned_alloc); compiled as
# gnu99 it uses posix_memalign() instead, as on the C99 compilers it supports
if [ "$EL" = 6 ]; then case $N in php-pecl-mongodb-1.[0-9].*|php-pecl-mongodb-1.1[0-9].*|php-pecl-mongodb-1.20.*)
  CLDN_OPTX="-std=gnu99"; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: C compiled as gnu99 (bundled libbson: posix_memalign instead of C11 aligned_alloc, absent from glibc 2.12)";; esac; fi
# php-pecl-mongodb 1.11, EL >= 9 / Fedora: built with the system mongo-c-driver (EPEL / Fedora 1.30), which no longer
# has symbols 1.11 uses (mongoc_global_mock_service_id: the module fails to load); built with its bundled libmongoc
# instead, as for older distributions
if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 9 ]; }; then case $N in php-pecl-mongodb-1.11.*)
  sed -i -E 's/^%bcond_without([[:space:]]+)syslib/%bcond_with\1syslib/' $S; grep -n 'bcond.*syslib' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: bundled libmongoc (the system mongo-c-driver 1.30 lacks symbols of mongodb 1.11)";; esac; fi
# php-pecl-mongodb, Fedora >= 45: the distribution has no mongo-c-driver 1.x (no pkgconfig(libbson-1.0) /
# pkgconfig(libmongoc-1.0)): built with its bundled libbson / libmongoc, as for the distributions without one
if [ -n "$FED" ] && [ "$FED" -ge 45 ] && grep -qE '^%bcond_without[[:space:]]+syslib' $S; then
  sed -i -E 's/^%bcond_without([[:space:]]+)syslib/%bcond_with\1syslib/' $S; grep -n 'bcond.*syslib' $S | head -2
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: bundled libbson / libmongoc (Fedora $FED has no mongo-c-driver 1.x)"; fi
