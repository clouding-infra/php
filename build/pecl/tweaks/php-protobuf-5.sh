# php-protobuf-5: C11 atomics (stdatomic.h), which GCC 4.7 (Debian 7 wheezy) and 4.8 (Ubuntu 14.04 trusty) lack
if [ "$C" = wheezy ] || [ "$C" = trusty ]; then CLDN_GCC=9; fi
