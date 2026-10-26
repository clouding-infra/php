#!/bin/bash
# PHP 4.4.9 cldn4 for Debian 7 wheezy (packages also for Ubuntu 12.04 precise): build -> package -> test on both
cd "$(dirname "$0")"; L=chain-wheezy.log; : > $L; rm -rf split-out-wheezy pkg3-wheezy split-test-wheezy split-test-precise; mkdir -p split-out-wheezy pkg3-wheezy split-test-wheezy split-test-precise
docker rm -f php4-w-build php4-w-package >/dev/null 2>&1
docker run --name php4-w-build -v $PWD/src:/work/src:ro -v $PWD/split-out-wheezy:/work/split-out -v $PWD/build-split2-wheezy.sh:/work/build.sh:ro debian/eol:wheezy /bin/bash /work/build.sh
echo "build cli=$(cat split-out-wheezy/cli.exit) cgi=$(cat split-out-wheezy/cgi.exit) apache2=$(cat split-out-wheezy/apache2.exit) modules=$(ls split-out-wheezy/apache-modules 2>/dev/null | tr '\n' ' ')" >> $L
docker run --name php4-w-package -e CLDN_N=4 -v $PWD/src:/work/src:ro -v $PWD/split-out-wheezy:/work/split-out:ro -v $PWD/pkg3-wheezy:/work/pkg3 -v $PWD/package-split2-wheezy.sh:/work/package.sh:ro debian/eol:wheezy /bin/bash /work/package.sh; echo "package exit=$?" >> $L
ls pkg3-wheezy/*.deb >> $L 2>&1
for t in debian/eol:wheezy:split-test-wheezy ubuntu:12.04:split-test-precise; do img=${t%:*}; d=${t##*:}
  docker run --rm -v $PWD/pkg3-wheezy:/work/pkg3:ro -v $PWD/$d:/work/split-test -v $PWD/test-split-wheezy.sh:/work/test.sh:ro $img /bin/bash /work/test.sh > $d/result.txt 2>&1; echo "test $d exit=$?" >> $L; done
docker rm php4-w-build php4-w-package >/dev/null 2>&1; echo DONE >> $L
