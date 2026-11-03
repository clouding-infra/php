#!/bin/bash
# For one EL/Fedora release: private ImageMagick (if not built yet) -> php-pecl-imagick --with im6 for each PHP collection
# given -> test in a fresh container. usage: chain-imagick-rpm.sh <release e.g. el10> <image> <XY...>
R=$1; I=$2; shift 2; W=/root/php-repos-build; L=$W/pecl/out/chain-imagick-$R.log; : > $L
run() { docker rm -f $1 >/dev/null 2>&1; docker run --name $1 -v $W:/work $I "${@:2}" >/dev/null 2>&1; docker rm $1 >/dev/null 2>&1; }
if ! ls $W/pecl/out/$R/privlibs/php-cldn-imagemagick-6*.x86_64.rpm >/dev/null 2>&1; then
  run pecl-im-$R /work/pecl/rpm/build-privlib-rpm.sh php-cldn-imagemagick.spec
  echo "imagemagick exit=$(cat $W/pecl/out/$R/privlibs/build-php-cldn-imagemagick.exit)" >> $L; [ "$(cat $W/pecl/out/$R/privlibs/build-php-cldn-imagemagick.exit)" = 0 ] || exit 1
fi
for v in "$@"; do
  [ "$(cat $W/pecl/out/$R/php$v/php-pecl-imagick/build.exit 2>/dev/null)" = 0 ] || run pecl-imk-$R-$v /work/pecl/rpm/build-pecl-rpm.sh $v php-pecl-imagick-3.8.1-4.remi.src.rpm --define "_with_im6 1"
  echo "php$v imagick exit=$(cat $W/pecl/out/$R/php$v/php-pecl-imagick/build.exit)" >> $L
done
timeout 2400 docker run --rm -v $W:/work $I bash /work/pecl/rpm/test-imagick-rpm.sh "$@" >> $L 2>&1
echo CHAIN_DONE >> $L
