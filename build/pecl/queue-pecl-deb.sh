#!/bin/bash
# Build every Sury PECL source package (/work/pecl/src, from sury-pecl-map.json) for one release, one after another.
# Resumable: sources whose out/<release>/<source>/build.exit is 0 are skipped. usage: queue-pecl-deb.sh <release> <image>
C=$1; I=$2; W=/root/php-repos-build; P=$W/pecl; S=$P/out/queue-pecl-$C.txt; touch $S
# prepared base image of the release (toolchain, dh-php, every phpX.Y-dev), made once: each source then only installs
# its own build dependencies
if ! docker image inspect pecl-base:$C >/dev/null 2>&1; then
  docker rm -f pecl-base-$C >/dev/null 2>&1
  docker run --name pecl-base-$C -e PECL_BASE_ONLY=1 -e PECL_OUT=$P/out/$C/_base -v $W:/work $I /work/pecl/build-pecl.sh dh-php_5.21+ubuntu22.04.1+deb.sury.org+1.dsc >/dev/null 2>&1
  [ "$(cat $P/out/$C/_base/build.exit 2>/dev/null)" = 0 ] || { echo "BASE IMAGE FAILED" >> $S; exit 1; }
  docker commit pecl-base-$C pecl-base:$C >/dev/null; docker rm pecl-base-$C >/dev/null
fi
for dsc in $(python3 -c "
import json
m = json.load(open('$P/sury-pecl-map.json'))
for s, vs in sorted(m.items()):
    if s in ('php-imagick',): continue
    for v in vs: print('%s_%s.dsc' % (s, v.split(':', 1)[-1]))"); do
  src=${dsc%%_*}; o=$P/out/$C/$src
  # (heavy sources, ~15 GB and hours each: built one at a time by queue-heavy.sh, not in the per-release queues)
  case $src in php-grpc|php-grpc-5) [ -n "$QUEUE_HEAVY" ] || continue;; *) [ -z "$QUEUE_HEAVY" ] || continue;; esac
  # (several versions of one source: each goes to its own directory)
  n=$(python3 -c "import json; print(len(json.load(open('$P/sury-pecl-map.json'))['$src']))"); [ "$n" -gt 1 ] && o=$P/out/$C/$src-${dsc#*_}
  # (done only if the build succeeded AND produced packages)
  [ "$(cat $o/build.exit 2>/dev/null)" = 0 ] && ls $o/packages/*.deb >/dev/null 2>&1 && continue
  docker rm -f pecl-q${QUEUE_HEAVY:+h}r-$C >/dev/null 2>&1
  # (PECL_BASE_ONLY= : the base image keeps the PECL_BASE_ONLY=1 it was made with; clear it for the real build)
  docker run --name pecl-q${QUEUE_HEAVY:+h}r-$C -e PECL_BASE_ONLY= -e PECL_OUT=$o -v $W:/work pecl-base:$C /work/pecl/build-pecl.sh $dsc >/dev/null 2>&1; docker rm pecl-q${QUEUE_HEAVY:+h}r-$C >/dev/null 2>&1
  e=$(cat $o/build.exit 2>/dev/null || echo none); n=$(ls $o/packages 2>/dev/null | grep -c '\.deb$'); [ "$e" = 0 ] && [ "$n" = 0 ] && e=NODEBS
  echo "$src ${dsc#*_} exit=$e debs=$n" >> $S
done
echo QUEUE_DONE >> $S
