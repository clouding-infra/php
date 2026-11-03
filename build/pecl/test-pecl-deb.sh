#!/bin/bash
# Fresh container of the release: for every PECL extension package built for it (pecl/out/<release>/*/packages,
# phpX.Y-<ext>), install phpX.Y-cli and that package alone (plus the companion extensions it needs loaded first but
# does not declare, as in Sury's packages) from the local build output, then check that PHP starts without load
# warnings and that every module the package enables (the extension= lines of its mods-available/*.ini) is loaded;
# the packages are removed again before the next one (some extensions conflict with each other, e.g. swoole/openswoole).
# usage: test-pecl-deb.sh <release dir name>   prints "OK|FAIL|NOINI <package> <details>" lines, then PECL_TEST_DONE
C=$1; export DEBIAN_FRONTEND=noninteractive LANG=C
grep -q precise /etc/lsb-release 2>/dev/null && sed -i -E 's#http://(archive|security).ubuntu.com/ubuntu#http://old-releases.ubuntu.com/ubuntu#' /etc/apt/sources.list
apt-get update -q >/dev/null 2>&1; apt-get -y -q install --no-install-recommends dpkg-dev >/dev/null 2>&1
mkdir -p /r; for d in /work/deps/$C /work/out/$C/php*/packages /work/$C-privlibs/out /work/pecl/out/$C/privlibs /work/pecl/out/$C/*/packages; do cp $d/*.deb /r/ 2>/dev/null; done
rm -f /r/*-dbgsym_* /r/*-build-deps_*; (cd /r && dpkg-scanpackages -m . /dev/null > Packages 2>/dev/null); echo "deb [trusted=yes] file:/r ./" > /etc/apt/sources.list.d/r.list
printf 'Package: *\nPin: origin ""\nPin-Priority: 900\n' > /etc/apt/preferences.d/local-first; apt-get update -q >/dev/null 2>&1
ok=0; bad=0; noini=0
for p in $(ls /work/pecl/out/$C/*/packages/ 2>/dev/null | sed -n 's/^\(php[0-9]\.[0-9]-[a-z0-9_-]*\)_[^_]*_amd64\.deb$/\1/p' | sort -u); do
  v=${p%%-*}; v=${v#php}; e=${p#php$v-}
  # (companion extensions loaded first, which these packages do not declare, as in Sury's)
  # (propro: only before PHP 8, where http/pq use it; phalcon4 needs psr)
  comp=""; case $e in http|pq) comp="php$v-raphf"; [ ${v%%.*} -lt 8 ] && comp="$comp php$v-propro";; apcu-bc) comp="php$v-apcu";; ps) comp="php$v-gd";; mysqlnd-ms) comp="php$v-mysql";; phalcon4) comp="php$v-psr";; esac
  ca=""; for c in $comp; do apt-cache show $c >/dev/null 2>&1 && ca="$ca $c"; done
  apt-get -y -q install --no-install-recommends php$v-cli $ca $p >/tmp/i.log 2>&1 || { echo "FAIL $p install: $(grep -E '^E:|Depends:' /tmp/i.log | head -2 | tr '\n' ' ' | cut -c1-200)"; bad=$((bad+1)); continue; }
  inis=$(dpkg -L $p | grep '/mods-available/.*\.ini$')
  if [ -z "$inis" ]; then echo "NOINI $p (no mods-available ini, as in Sury's package)"; noini=$((noini+1)); apt-get -y -q purge $p $ca >/dev/null 2>&1; continue; fi
  W=$(php$v -v 2>&1 | grep -iE 'warning|unable to load|undefined symbol|cannot open|cannot load' | head -2 | tr '\n' ' ')
  mods=$(for i in $inis; do sed -n -E 's/^ *(zend_)?extension *= *"?([^" ]*)"?.*/\2/p' $i; done | sed 's#.*/##; s/\.so$//' | tr '\n' ' ')
  miss=""; for m in $mods; do php$v -m 2>/dev/null | tr 'A-Z' 'a-z' | grep -qx "$(echo $m | tr 'A-Z' 'a-z')" || php$v -r "exit(extension_loaded('$m') ? 0 : 1);" 2>/dev/null || miss="$miss $m"; done
  # (MODTEST=1: and the module test (test-fed/modtest.php) passes for each of its modules: a real operation of the
  # extension where one is possible without external servers, otherwise its core API)
  mt=""; if [ "$MODTEST" = 1 ] && [ -z "$W" ] && [ -z "$miss" ]; then o=$(php$v -d apc.enable_cli=1 /work/test-fed/modtest.php 2>&1)
    echo "$o" | grep -q '^MODTEST_' || mt=" modtest=[$(echo "$o" | tail -2 | tr '\n' ' ' | cut -c1-160)]"
    for m in $mods; do f=$(echo "$o" | grep -i -E "^FAIL $m:" | head -1 | cut -c1-160); [ -z "$f" ] || mt="$mt modtest=[$f]"; done; fi
  if [ -z "$W" ] && [ -z "$miss" ] && [ -z "$mt" ] && [ -n "$mods" ]; then echo "OK $p ($mods)${MODTEST:+ modtest}"; ok=$((ok+1)); elif [ -n "$mt" ]; then echo "FAIL $p mods=[$mods]$mt" | cut -c1-300; bad=$((bad+1)); else echo "FAIL $p mods=[$mods] missing=[$miss] warn=[$W]" | cut -c1-300; bad=$((bad+1)); fi
  apt-get -y -q purge $p $ca >/dev/null 2>&1
done
echo "PECL_TEST_DONE ok=$ok fail=$bad noini=$noini"
