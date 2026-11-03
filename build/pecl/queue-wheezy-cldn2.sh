#!/bin/bash
# wheezy/precise PHP 5.6-8.5 rebuilt as cldn2: phpapi Provides and the -dev libtool dependency restored (Sury's
# override_dh_gencontrol-arch recipe is kept; precise-substvars runs inside it). Two builds at a time.
cd /root/php-repos-build; L=pecl/out/queue-wheezy-cldn2.log; : > $L
R="phpapi Provides and the phpX.Y-dev libtool dependency restored (the precise minimum-version adjustment now runs inside Sury's override_dh_gencontrol-arch recipe instead of replacing it)."
one() { v=$1; s=build-run-wheezy-${v/./}.sh; cp build-wheezy-v2.sh $s; chmod +x $s; c=deb-wheezy-c2-${v/./}; docker rm -f $c >/dev/null 2>&1; rm -f out/wheezy/php$v/build.exit
  docker run --name $c -e CLDN_N=2 -e "CLDN_REASON=$R" -v /root/php-repos-build:/work debian/eol:wheezy /work/$s debian7 4 php$v >/dev/null 2>&1; docker rm $c >/dev/null 2>&1
  p=out/wheezy/php$v/packages; cli=$(ls $p/php$v-cli_*.deb 2>/dev/null); dev=$(ls $p/php$v-dev_*.deb 2>/dev/null)
  echo "php$v exit=$(cat out/wheezy/php$v/build.exit 2>/dev/null) ver=$(dpkg-deb -f $cli Version 2>/dev/null) provides=$(dpkg-deb -f $cli Provides 2>/dev/null | grep -o 'phpapi-[0-9]*') devlibtool=$(dpkg-deb -f $dev Depends 2>/dev/null | grep -o 'libtool[^,]*')" >> $L; }
for pair in "5.6 7.0" "7.1 7.2" "7.3 7.4" "8.0 8.1" "8.2 8.3" "8.4 8.5"; do set -- $pair; one $1 & one $2 & wait; done; echo QUEUE_DONE >> $L
