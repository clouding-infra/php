#!/bin/bash
# PECL publish 2026-11-03, follow-up of import-pecl-apt.sh: php-repos-audit requires every binary's exact source in the
# same release/component (apt-source-audit.py); the PECL sources were imported into deps only. For each suite and each
# phpX.Y component, the sources (.dsc + files, from the staged deps) of the binaries staged in that component are
# included there too (additive; nothing is removed). Then export, the source audit and the Cloudflare purge of the dists.
U=/srv/php-repos/ubuntu; S=/srv/publish-pecl/apt; R="reprepro -b $U"; L=/srv/publish-pecl/import-apt-sources.log; : > $L
add() { # <target codename> <staged codename>
  local t=$1 s=$2 n=0
  for cd in $S/$s/php*/; do comp=$(basename $cd)
    for d in $(for f in $cd*.deb; do [ -f "$f" ] || continue
        src=$(dpkg-deb -f "$f" Source); v=$(dpkg-deb -f "$f" Version); [ -n "$src" ] || src=$(dpkg-deb -f "$f" Package)
        case "$src" in *"("*) v=$(echo "$src" | sed -E 's/.*\((.*)\).*/\1/'); src=${src%% *};; esac
        echo "$S/$s/deps/${src}_${v#*:}.dsc"; done | sort -u); do
      [ -f "$d" ] || { echo "NO DSC $t $comp $d" >> $L; continue; }
      $R -C $comp includedsc $t "$d" >> $L 2>&1 && n=$((n+1)); done; done
  echo "$t: $n sources added to the phpX.Y components"; }
for c in trusty xenial bionic focal resolute wheezy jessie stretch buster; do add $c $c; done
add precise wheezy
$R export >> $L 2>&1; $R check >> $L 2>&1 && echo "reprepro check ok"
echo "NO DSC: $(grep -c '^NO DSC' $L)"; grep -iE 'error|failed|refus' $L | head -10
/usr/local/sbin/apt-source-audit.py | grep -c ' ours ' | sed 's/^/ours still missing: /'
P=""; for c in trusty xenial bionic focal resolute wheezy jessie stretch buster precise; do P="$P /ubuntu/dists/$c/ /debian/dists/$c/"; done
/usr/local/sbin/php-repos-cf-purge $P | tail -1 | cut -c1-80
