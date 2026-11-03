#!/bin/bash
# On the build host: build private libraries for one release, in order, from Debian 12 sources (pecl/src-deb12).
# usage: privlib.sh <release> <image> <lib>=<source .dsc> ...   (result lines: out/privlib-<release>.txt)
C=$1; I=$2; shift 2; W=/root/php-repos-build; S=$W/pecl/out/privlib-$C.txt
for a in "$@"; do l=${a%%=*}; d=${a#*=}
  docker rm -f pecl-pl-$C >/dev/null 2>&1
  docker run --name pecl-pl-$C -e PRIVLIB_SRC=/work/pecl/src-deb12 -v $W:/work $I /work/pecl/build-privlib.sh $l $d >/dev/null 2>&1; docker rm pecl-pl-$C >/dev/null 2>&1
  e=$(cat $W/pecl/out/$C/privlibs/build-$l.exit 2>/dev/null || echo none); echo "$(date +%H:%M) $l $d exit=$e" >> $S
  # (PRIVLIB_STOP=1: stop at the first failure, for libraries that depend on the previous ones)
  [ "$e" = 0 ] || [ -z "$PRIVLIB_STOP" ] || { echo "STOP (failed: $l)" >> $S; exit 1; }
done
echo PRIVLIB_DONE >> $S
