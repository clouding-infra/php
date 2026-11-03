# php-redis-4: GCC 4.7 (Debian 7 wheezy) / 4.8 (Ubuntu 14.04 trusty) report __has_attribute but no warn_unused_result, which leaves
# REDIS_NODISCARD undefined in common.h: built with a newer GCC there
if [ "$C" = wheezy ] || [ "$C" = trusty ]; then CLDN_GCC=9; fi
