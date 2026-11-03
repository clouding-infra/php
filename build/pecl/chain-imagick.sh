#!/bin/bash
# For one release: private ImageMagick -> dh-php 5.21 (build tool) -> php-imagick -> test in fresh container(s).
# usage: chain-imagick.sh <release> <image> [extra test image]   (on the build host, /root/php-repos-build)
C=$1; I=$2; I2=$3; W=/root/php-repos-build; L=$W/pecl/out/chain-imagick-$C.log; mkdir -p $W/pecl/out; : > $L
run() { docker rm -f $1 >/dev/null 2>&1; docker run --name $1 -v $W:/work $I "${@:2}" >/dev/null 2>&1; docker rm $1 >/dev/null 2>&1; }
run pecl-im-$C /work/pecl/build-privlib.sh imagemagick imagemagick_6.9.11.60+dfsg-1.6+deb12u14.dsc
echo "imagemagick exit=$(cat $W/pecl/out/$C/privlibs/build-imagemagick.exit)" >> $L; [ "$(cat $W/pecl/out/$C/privlibs/build-imagemagick.exit)" = 0 ] || exit 1
if ! ls $W/pecl/out/$C/tools/dh-php_5.21*.deb >/dev/null 2>&1; then
  run pecl-dhphp-$C /work/pecl/build-pecl.sh dh-php_5.21+ubuntu22.04.1+deb.sury.org+1.dsc
  echo "dh-php exit=$(cat $W/pecl/out/$C/dh-php/build.exit)" >> $L; [ "$(cat $W/pecl/out/$C/dh-php/build.exit)" = 0 ] || exit 1
  mkdir -p $W/pecl/out/$C/tools; cp $W/pecl/out/$C/dh-php/packages/dh-php_*_all.deb $W/pecl/out/$C/tools/
fi
run pecl-imagick-$C /work/pecl/build-pecl.sh php-imagick_3.8.1-1+ubuntu22.04.1+deb.sury.org+1.dsc
echo "php-imagick exit=$(cat $W/pecl/out/$C/php-imagick/build.exit) debs=$(ls $W/pecl/out/$C/php-imagick/packages | grep -c '\.deb$')" >> $L; [ "$(cat $W/pecl/out/$C/php-imagick/build.exit)" = 0 ] || exit 1
for t in $I $I2; do echo "== test in $t" >> $L; timeout 1500 docker run --rm -v $W:/work $t bash /work/pecl/test-imagick-deb.sh $C >> $L 2>&1; done
echo CHAIN_DONE >> $L
