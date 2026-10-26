#!/bin/bash
# PHP 4.4.9 cldn4 (soporte@clouding.io): build (cli/cgi/apache2 + scripted apache-modules step) -> package -> test
cd "$(dirname "$0")"; L=chain.log; : > $L; rm -rf split-out pkg3 split-test; mkdir -p split-out pkg3 split-test
docker rm -f php4-v4-build php4-v4-package php4-v4-test >/dev/null 2>&1
docker run --name php4-v4-build -v $PWD/src:/work/src:ro -v $PWD/split-out:/work/split-out -v $PWD/build-split2.sh:/work/build.sh:ro ubuntu:14.04 /bin/bash /work/build.sh
echo "build cli=$(cat split-out/cli.exit) cgi=$(cat split-out/cgi.exit) apache2=$(cat split-out/apache2.exit) modules=$(ls split-out/apache-modules 2>/dev/null | tr '\n' ' ')" >> $L
docker run --name php4-v4-package -e CLDN_N=4 -v $PWD/src:/work/src:ro -v $PWD/split-out:/work/split-out:ro -v $PWD/pkg3:/work/pkg3 -v $PWD/package-split2.sh:/work/package.sh:ro ubuntu:14.04 /bin/bash /work/package.sh; echo "package exit=$?" >> $L
ls pkg3/*.deb >> $L 2>&1
docker run --name php4-v4-test -v $PWD/pkg3:/work/pkg3:ro -v $PWD/split-test:/work/split-test -v $PWD/test-split.sh:/work/test.sh:ro ubuntu:14.04 /bin/bash /work/test.sh > split-test/result.txt 2>&1; echo "test exit=$?" >> $L
docker rm php4-v4-build php4-v4-package php4-v4-test >/dev/null 2>&1; echo DONE >> $L
