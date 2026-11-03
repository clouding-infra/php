#!/bin/bash
# Rebuild Remi's PECL extension source RPMs for our PHP collections of one EL/Fedora release, one after another: for each
# collection, PEAR (needed by every PECL spec) and the newest Remi version of each extension that supports that PHP
# version (remi-pick.py), the extensions
# others build on (igbinary, msgpack, apcu, raphf, propro, libsodium) first. Resumable: a build whose build.exit is 0
# and which produced RPMs is skipped. imagick is built by chain-imagick-rpm.sh (with ImageMagick 6).
# usage: queue-pecl-rpm.sh <release e.g. el9> <image> <XY ...>     (results: out/queue-pecl-rpm-<release>.txt)
R=$1; I=$2; shift 2; W=/root/php-repos-build; P=$W/pecl; S=$P/out/queue-pecl-rpm-$R.txt; touch $S
export PECL_SRPM_DIR=/work/pecl/rpm/remi/srpms
# prepared base image of the release (repositories, rpm-build, compilers), made once
if ! docker image inspect pecl-rpm-base:$R >/dev/null 2>&1; then
  docker rm -f pecl-rpm-base-$R >/dev/null 2>&1
  docker run --name pecl-rpm-base-$R -e RPM_BASE_ONLY=1 -v $W:/work $I /work/pecl/rpm/build-pecl-rpm.sh 00 php-pecl-imagick-3.8.1-4.remi.src.rpm >/dev/null 2>&1
  [ "$(cat $P/out/$R/php00/php-pecl-imagick/build.exit 2>/dev/null)" = 0 ] || { echo "BASE IMAGE FAILED" >> $S; exit 1; }
  docker commit pecl-rpm-base-$R pecl-rpm-base:$R >/dev/null; docker rm pecl-rpm-base-$R >/dev/null; rm -rf $P/out/$R/php00
fi
for V in "$@"; do
  python3 $P/rpm/remi-pick.py $P/rpm/remi/specs.json $V | awk '{print $3}' | grep -v '^php-pecl-imagick-' |
    awk '{p=9; if ($0 ~ /^php-pear-[0-9]/) p=0; else if ($0 ~ /^php-pecl-(igbinary|msgpack|apcu|raphf|propro|libsodium)[0-9]*-[0-9]/) p=1; print p, $0}' | sort -k1,1n -k2 | awk '{print $2}' > /tmp/pick-$R-$V.txt
  while read srpm; do
    n=${srpm%.src.rpm}; name=$(echo $n | sed -E 's/-[^-]+-[^-]+$//'); o=$P/out/$R/php$V/$name
    [ "$(cat $o/build.exit 2>/dev/null)" = 0 ] && ls $o/*.x86_64.rpm $o/*.noarch.rpm 2>/dev/null | grep -q . && continue
    docker rm -f pecl-rq-$R >/dev/null 2>&1
    docker run --name pecl-rq-$R -e RPM_BASE_ONLY= -e PECL_SRPM_DIR=$PECL_SRPM_DIR -v $W:/work pecl-rpm-base:$R /work/pecl/rpm/build-pecl-rpm.sh $V $srpm >/dev/null 2>&1; docker rm pecl-rq-$R >/dev/null 2>&1
    e=$(cat $o/build.exit 2>/dev/null || echo none); c=$(ls $o 2>/dev/null | grep -cE '\.(x86_64|noarch)\.rpm$'); [ "$e" = 0 ] && [ "$c" = 0 ] && e=NORPMS
    echo "$V $srpm exit=$e rpms=$c" >> $S
  done < /tmp/pick-$R-$V.txt
done
echo QUEUE_DONE >> $S
