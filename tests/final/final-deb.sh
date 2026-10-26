#!/bin/bash
# Final test (published repository) for one Debian/Ubuntu release x PHP version in a fresh container, using the exact
# website script (/s/<dist>-<php>.sh). usage: final-deb.sh <dist> <php>   (/s scripts, /t test-fed)
d=$1; v=$2; export DEBIAN_FRONTEND=noninteractive LANG=C; S=/s/$d-$v.sh; R=""
r() { R="$R $1=$2"; }
# (Debian 11 bullseye LTS ended 2026-08: its mirrors moved to archive.debian.org)
[ "$d" = bullseye ] && for f in /etc/apt/sources.list /etc/apt/sources.list.d/debian.sources; do [ -f $f ] && sed -i -e 's#deb.debian.org/debian-security#archive.debian.org/debian-security#; s#security.debian.org/debian-security#archive.debian.org/debian-security#; s#deb.debian.org/debian#archive.debian.org/debian#' $f; done
[ "$d" = precise ] && sed -i -E 's#http://(archive|security).ubuntu.com/ubuntu#http://old-releases.ubuntu.com/ubuntu#' /etc/apt/sources.list
apt-get update -q >/dev/null 2>&1; apt-get -y -q install --no-install-recommends curl wget ca-certificates >/dev/null 2>&1
if [ "$v" = 4.4 ]; then CLI=php4-cldn-cli; EXTRA=php4-cldn-cgi; else CLI=php$v-cli; EXTRA=php$v-fpm; fi
# baseline: the distribution's own phpX.Y when it ships one (upgrade path), otherwise nothing installed yet
BASE=none; if [ "$v" != 4.4 ] && apt-cache policy $CLI 2>/dev/null | grep -q 'Candidate: [0-9]'; then
  apt-get -y -q install --no-install-recommends $CLI $EXTRA >/tmp/b.log 2>&1 && BASE="distro:$(dpkg-query -W -f='${Version}' $CLI)"; fi
r base "$BASE"
# run 1
O1=$(sh $S 2>&1); E1=$?
if [ "$BASE" = none ]; then echo "$O1" | grep -q 'No installed PHP' && [ $E1 = 0 ] && r run1 none-ok || { r run1 FAIL; echo "$O1" | tail -15; }
  apt-get -y -q install --no-install-recommends $CLI $EXTRA >/tmp/i.log 2>&1 || { tail -15 /tmp/i.log; r install FAIL; }
  O2=$(sh $S 2>&1); E2=$?; echo "$O2" | grep -q 'Everything is already up to date' && [ $E2 = 0 ] && r run2 uptodate-ok || { r run2 FAIL; echo "$O2" | tail -15; }
else echo "$O1" | grep -q '^Done\.' && [ $E1 = 0 ] && r run1 upgraded-ok || { r run1 FAIL; echo "$O1" | tail -20; }; fi
# second (or third) run: nothing to do
O3=$(sh $S 2>&1); E3=$?; echo "$O3" | grep -q 'Everything is already up to date' && [ $E3 = 0 ] && r rerun ok || { r rerun FAIL; echo "$O3" | tail -10; }
# installed version is the repository's candidate
IV=$(dpkg-query -W -f='${Version}' $CLI 2>/dev/null); CV=$(apt-cache policy $CLI | awk '/Candidate:/{print $2}')
[ -n "$IV" ] && [ "$IV" = "$CV" ] && apt-cache policy $CLI | grep -A1 "\*\*\* $IV" | grep -q php-repos.clouding.io && r version "$IV" || r version "FAIL($IV/$CV)"
# negative: a script for another release must refuse to run
N=focal; [ "$d" = focal ] && N=bionic; [ -f /s/$N-$v.sh ] || N=$(ls /s | grep -- "-$v.sh$" | grep -v "^$d-" | head -1 | sed "s/-$v.sh//")
ON=$(sh /s/$N-$v.sh 2>&1); EN=$?; [ $EN != 0 ] && echo "$ON" | grep -q 'This system is not' && r wrongdist refused-ok || r wrongdist FAIL
# SAPIs: every package of this PHP version from the published repository (PHP 4.4: CLI + Apache module check only)
if [ "$v" = 4.4 ]; then
  apt-get -y -q install --no-install-recommends php4-cldn >/tmp/p4.log 2>&1 && /opt/php4-cldn/bin/php4 -r 'echo "PHP4_OK ".phpversion()."\n";' | grep -q PHP4_OK && r sapi php4-ok || r sapi FAIL
else
  SO=$(bash /t/sapitest-deb.sh $v live 2>&1); echo "$SO" | grep -q '^SAPITEST_OK' && r sapi "$(echo "$SO" | grep '^SAPI ' | sed 's/^SAPI \(mod_php\): MODTEST_OK \([a-z0-9_-]*\) .* \([0-9]*\)$/\1:\2:\3/; s/^SAPI \([a-z]*\): MODTEST_OK.* \([0-9]*\)$/\1:\2/; s/^SAPI \([a-z_]*\): FAILED/\1:FAIL/' | tr '\n' ',')" || { r sapi FAIL; echo "$SO" | grep -E '^SAPI|FAIL' | head -20; }
fi
echo "FINAL $d php$v$R"
