#!/bin/bash
# Final matrix: every published distribution x PHP version (from the live availability.json), website script + SAPI test,
# each in a fresh container, $J at a time. Results: final/results/<dist>-<php>.log, summary in final/summary.txt.
# usage: run-final.sh [dist...]   (default: all)
cd "$(dirname "$0")"; J=${J:-6}; mkdir -p results; : > summary.txt
curl -fsS https://php-repos.clouding.io/availability.json -o availability.json
img() { case $1 in precise) echo ubuntu:12.04;; trusty) echo ubuntu:14.04;; xenial) echo ubuntu:16.04;; bionic) echo ubuntu:18.04;;
  focal) echo ubuntu:20.04;; jammy) echo ubuntu:22.04;; noble) echo ubuntu:24.04;; resolute) echo ubuntu:26.04;;
  wheezy) echo debian/eol:wheezy;; jessie) echo debian/eol:jessie;; stretch) echo debian/eol:stretch;; buster) echo debian/eol:buster;;
  bullseye) echo debian:bullseye;; bookworm) echo debian:bookworm;; trixie) echo debian:trixie;;
  el6) echo centos:6;; el7) echo centos:7;; el8) echo almalinux:8;; el9) echo almalinux:9;; el10) echo almalinux:10;;
  fc43) echo fedora:43;; fc44) echo fedora:44;; fc45) echo fedora:45;; amzn2) echo amazonlinux:2;; esac; }
one() { d=$1 v=$2; i=$(img $d); case $d in el*|fc*|amzn2) t=final-rpm.sh;; *) t=final-deb.sh;; esac
  timeout 2400 docker run --rm -v $PWD/scripts:/s:ro -v $PWD/..:/t:ro -v "$PWD/../../build/rpm:/w:ro" -v $PWD/$t:/f.sh:ro $i bash /f.sh $d $v > results/$d-$v.log 2>&1
  l=$(grep '^FINAL ' results/$d-$v.log | tail -1); echo "${l:-FINAL $d php$v NO_RESULT (see results/$d-$v.log)}" >> summary.txt; }
DISTS=${*:-$(python3 -c "import json; print(' '.join(k for k in json.load(open('availability.json')) if not k.startswith('_')))")}
n=0; for d in $DISTS; do for v in $(python3 -c "import json,sys; print(' '.join(json.load(open('availability.json')).get('$d', [])))"); do
  one $d $v & n=$((n+1)); [ $((n % J)) = 0 ] && wait; done; done; wait; echo DONE >> summary.txt
