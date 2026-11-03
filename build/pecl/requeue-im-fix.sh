#!/bin/bash
cd /root/php-repos-build/pecl
for x in "trusty ubuntu:14.04" "xenial ubuntu:16.04" "bionic ubuntu:18.04" "focal ubuntu:20.04" "resolute ubuntu:26.04"; do set -- $x
  docker rm -f pecl-imfix-$1 >/dev/null 2>&1; docker run --name pecl-imfix-$1 -v /root/php-repos-build:/work $2 /work/pecl/build-privlib.sh imagemagick imagemagick_6.9.11.60+dfsg-1.6+deb12u14.dsc >/dev/null 2>&1; docker rm pecl-imfix-$1 >/dev/null 2>&1
  echo "$1 imagemagick exit=$(cat out/$1/privlibs/build-imagemagick.exit)" >> out/requeue-im-fix.log
  [ "$1" = resolute ] && ./chain-imagick.sh resolute ubuntu:26.04 && continue
  timeout 1500 docker run --rm -v /root/php-repos-build:/work $2 bash /work/pecl/test-imagick-deb.sh $1 2>&1 | tail -2 >> out/requeue-im-fix.log
done; echo REQUEUE_DONE >> out/requeue-im-fix.log
