#!/bin/bash
# PECL publish 2026-11-03, APT part, on php-repos.clouding.io: import the staged PECL packages (/srv/publish-pecl/apt/
# <codename>/<component>/, from publish/stage-pecl.sh) into reprepro. jessie / stretch / buster are staged as their own
# trees (the trusty / xenial / bionic packages minus the sources that failed there); precise gets wheezy's, as before.
# The suites and components exist already. Every file is new (PECL extensions, private libraries, their sources).
U=/srv/php-repos/ubuntu; S=/srv/publish-pecl/apt; R="reprepro -b $U"; L=/srv/publish-pecl/import-apt.log; : > $L
imp() { # <target codename> <staged codename>
  local t=$1 s=$2 b; b=$($R list $t | wc -l)
  for cd in $S/$s/*/; do comp=$(basename $cd)
    ls $cd*.deb >/dev/null 2>&1 && $R -C $comp includedeb $t $cd*.deb >> $L 2>&1
    for d in $cd*.dsc; do [ -f "$d" ] || continue; $R -C $comp includedsc $t "$d" >> $L 2>&1; done
  done; echo "imported $s -> $t: $b -> $($R list $t | wc -l) entries"; }
for c in trusty xenial bionic focal resolute wheezy jessie stretch buster; do imp $c $c; done
imp precise wheezy
$R export >> $L 2>&1; $R check >> $L 2>&1 && echo "reprepro check ok"
grep -iE 'error|failed|refus|already registered' $L | head -20 || true
# (availability, then Cloudflare: only the dists of these suites, under both URL trees, /ubuntu/ and its /debian/ alias)
/usr/local/sbin/php-repos-availability
P=""; for c in trusty xenial bionic focal resolute wheezy jessie stretch buster precise; do P="$P /ubuntu/dists/$c/ /debian/dists/$c/"; done
/usr/local/sbin/php-repos-cf-purge $P /availability.json | tail -2
