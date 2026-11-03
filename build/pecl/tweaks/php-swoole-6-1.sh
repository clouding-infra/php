# php-swoole-6-1: C++11/14 code that GCC 4.7 (Debian 7 wheezy) and 4.8 (Ubuntu 14.04 trusty) cannot compile
if [ "$C" = wheezy ] || [ "$C" = trusty ]; then CLDN_GCC=9; fi
# (PostgreSQL client: where this release has the private libpq of its PHP builds, config.m4 is pointed at it)
cldn_privlib_dir libpq --with-postgres
