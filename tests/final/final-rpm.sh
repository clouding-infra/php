#!/bin/bash
# Final test (published repository) for one EL/Fedora release x PHP version in a fresh container, using the exact
# website script (/s/<dist>-<php>.sh). usage: final-rpm.sh <dist> <php>   (/s scripts, /t test-fed, /w rpm dir)
d=$1; v=$2; XY=$(echo $v | tr -d .); S=/s/$d-$v.sh; R=""; r() { R="$R $1=$2"; }
# the release's normal base setup: archived EL6/EL7 mirrors, EPEL where the website says it is required
case $d in
  el6) . /w/el6-repos.sh >/dev/null 2>&1;;
  el7) V=https://archive.kernel.org/centos-vault/7.9.2009
       sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/\$releasever|baseurl=$V|" /etc/yum.repos.d/CentOS-*.repo
       yum -y -q install epel-release >/dev/null 2>&1
       sed -i -e 's|^metalink=|#metalink=|' -e 's|^#baseurl=http://download.fedoraproject.org/pub/epel|baseurl=https://archives.fedoraproject.org/pub/archive/epel|' /etc/yum.repos.d/epel*.repo;;
  amzn2) amazon-linux-extras install -y epel >/dev/null 2>&1;;
  el8|el9|el10) dnf -y -q install epel-release >/dev/null 2>&1;;
esac
PM=yum; command -v dnf >/dev/null 2>&1 && PM=dnf
# run 1: nothing installed (also writes the repository file)
O1=$(sh $S 2>&1); E1=$?; echo "$O1" | grep -q 'No installed PHP' && [ $E1 = 0 ] && r run1 none-ok || { r run1 FAIL; echo "$O1" | tail -15; }
# baseline: CLI + FPM from the published repository
$PM -y -q install php$XY-php-cli php$XY-php-fpm >/tmp/i.log 2>&1 && r install ok || { r install FAIL; tail -15 /tmp/i.log; }
O2=$(sh $S 2>&1); E2=$?; echo "$O2" | grep -q 'Everything is already up to date' && [ $E2 = 0 ] && r rerun ok || { r rerun FAIL; echo "$O2" | tail -15; }
IV=$(rpm -q --qf '%{VERSION}-%{RELEASE}' php$XY-php-cli 2>/dev/null); r version "$IV"
# negative: a script for another release must refuse to run
N=el9; [ "$d" = el9 ] && N=el8; ON=$(sh /s/$N-$v.sh 2>&1); EN=$?; [ $EN != 0 ] && echo "$ON" | grep -q 'This system is not' && r wrongdist refused-ok || r wrongdist FAIL
SO=$(bash /t/sapitest-rpm.sh $XY 2>&1); echo "$SO" | grep -q '^SAPITEST_OK' && r sapi "$(echo "$SO" | grep '^SAPI ' | sed 's/^SAPI \(mod_php\): MODTEST_OK \([a-z0-9_-]*\) .* \([0-9]*\)$/\1:\2:\3/; s/^SAPI \([a-z]*\): MODTEST_OK.* \([0-9]*\)$/\1:\2/; s/^SAPI \([a-z_]*\): FAILED/\1:FAIL/' | tr '\n' ',')" || { r sapi FAIL; echo "$SO" | grep -E '^SAPI|FAIL|rror' | head -20; }
echo "FINAL $d php$v$R"
