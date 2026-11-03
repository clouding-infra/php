# php-amqp-1: config.m4 searches librabbitmq only in /usr/local and /usr
cldn_privlib_dir rabbitmq --with-librabbitmq-dir
# (the private librabbitmq is linked statically: it uses clock_gettime, in librt on Debian 7 wheezy, see wheezy-lrt.inc)
. /work/pecl/tweaks/wheezy-lrt.inc
