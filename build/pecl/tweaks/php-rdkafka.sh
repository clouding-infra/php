# php-rdkafka: config.m4 searches librdkafka only in /usr/local and /usr
cldn_privlib_dir rdkafka --with-rdkafka
# (the private librdkafka is linked statically: it uses clock_gettime, in librt on Debian 7 wheezy, see wheezy-lrt.inc)
. /work/pecl/tweaks/wheezy-lrt.inc
