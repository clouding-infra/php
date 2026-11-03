#!/bin/bash
# Fresh container of the release: for every PECL extension package built for the given collections
# (pecl/out/<release>/phpXY/*/phpXY-php-*.x86_64.rpm), install phpXY-php-cli and that package (its declared dependencies
# from the local build outputs, php-repos.clouding.io and EPEL, as a real user has them), then check that PHP starts
# without load warnings and that every module the package enables (the extension= lines of its ini files) is loaded;
# the package is removed again before the next one.
# usage: test-pecl-rpm.sh <XY...>   prints "OK|FAIL|NOINI <package> <details>" lines, then PECL_RPM_TEST_DONE
FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then OS=fc$FED; else EL=$(rpm -E %rhel); OS=el$EL; fi
if [ "$OS" = el6 ]; then . /work/el6-repos.sh >/dev/null 2>&1; PM=yum; elif [ "$OS" = el7 ]; then V=https://archive.kernel.org/centos-vault/7.9.2009
  sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/\$releasever|baseurl=$V|" /etc/yum.repos.d/CentOS-*.repo; PM=yum
# (EL >= 8: EPEL together with CRB / PowerTools, as EPEL itself requires and our users enable)
else PM=dnf; [ -n "$FED" ] || { $PM -y -q install epel-release dnf-plugins-core >/dev/null 2>&1; dnf config-manager --set-enabled crb >/dev/null 2>&1 || dnf config-manager --set-enabled powertools >/dev/null 2>&1; }; fi
$PM -y -q install createrepo_c >/dev/null 2>&1 || $PM -y -q install createrepo >/dev/null 2>&1
if [ "$OS" = el7 ]; then yum -y -q install epel-release >/dev/null 2>&1
  sed -i -e 's|^metalink=|#metalink=|' -e 's|^#baseurl=http://download.fedoraproject.org/pub/epel|baseurl=https://archives.fedoraproject.org/pub/archive/epel|' /etc/yum.repos.d/epel*.repo; fi
case $OS in fc*) RP=fedora/${OS#fc};; *) RP=el/${OS#el};; esac
printf '[php-repos]\nname=php-repos.clouding.io\nbaseurl=https://php-repos.clouding.io/%s/x86_64/\ngpgcheck=0\npriority=10\n' $RP > /etc/yum.repos.d/php-repos.repo
mkdir -p /cldnlocal; for v in "$@"; do for d in /work/rpm/out/$OS/php$v /work/rpm/out/$OS/php$v-pecl/* /work/pecl/out/$OS/php$v/*; do cp $d/*.rpm /cldnlocal/ 2>/dev/null; done; done
for d in /work/rpm/out/$OS/deps/* /work/pecl/out/$OS/privlibs; do cp $d/*.rpm /cldnlocal/ 2>/dev/null; done
rm -f /cldnlocal/*-debuginfo-* /cldnlocal/*-debugsource-* /cldnlocal/*.src.rpm; (createrepo_c -q /cldnlocal 2>/dev/null || createrepo -q /cldnlocal)
printf '[cldnlocal]\nname=local\nbaseurl=file:///cldnlocal\ngpgcheck=0\npriority=1\n' > /etc/yum.repos.d/cldnlocal.repo
ok=0; bad=0; noini=0
for v in "$@"; do
  $PM -y -q install php$v-php-cli >/dev/null 2>&1 || { echo "FAIL php$v-php-cli install"; bad=$((bad+1)); continue; }
  B=/opt/remi/php$v/root/usr/bin/php
  for f in /work/pecl/out/$OS/php$v/*/php$v-php-*.x86_64.rpm; do
    p=$(rpm -qp --qf '%{name}' $f 2>/dev/null); case $p in *-devel|*-debuginfo|"") continue;; esac
    [ -n "$ONLY" ] && ! echo $p | grep -qE "$ONLY" && continue
    $PM -y -q install $p >/tmp/i.log 2>&1 || { echo "FAIL $p install: $(grep -iE 'Error|Requires|nothing provides|conflicts' /tmp/i.log | head -2 | tr '\n' ' ' | cut -c1-220)"; bad=$((bad+1)); continue; }
    inis=$(rpm -ql $p | grep -E '\.ini$')
    if [ -z "$inis" ]; then echo "NOINI $p"; noini=$((noini+1)); $PM -y -q remove $p >/dev/null 2>&1; continue; fi
    W=$($B -v 2>&1 | grep -iE 'warning|unable to load|undefined symbol|cannot open|cannot load' | head -2 | tr '\n' ' ')
    mods=$(for i in $inis; do sed -n -E 's/^ *(zend_)?extension *= *"?([^" ]*)"?.*/\2/p' $i; done | sed 's#.*/##; s/\.so$//' | tr '\n' ' ')
    # (the module name can differ from its file name: libvirt-php.so registers "libvirt")
    miss=""; for m in $mods; do n=$(echo $m | sed -E 's/-php$//; s/^php_//'); $B -r "exit(extension_loaded('$m') || extension_loaded('$n') ? 0 : 1);" 2>/dev/null || $B -m 2>/dev/null | tr 'A-Z' 'a-z' | grep -qxE "$(echo $m | tr 'A-Z' 'a-z')|$(echo $n | tr 'A-Z' 'a-z')" || miss="$miss $m"; done
    # (MODTEST=1: and the module test (test-fed/modtest.php) passes for each of its modules: a real operation of the
    # extension where one is possible without external servers, otherwise its core API)
    mt=""; if [ "$MODTEST" = 1 ] && [ -z "$W" ] && [ -z "$miss" ]; then o=$($B -d apc.enable_cli=1 /work/test-fed/modtest.php 2>&1)
      echo "$o" | grep -q '^MODTEST_' || mt=" modtest=[$(echo "$o" | tail -2 | tr '\n' ' ' | cut -c1-160)]"
      for m in $mods; do n=$(echo $m | sed -E 's/-php$//; s/^php_//'); f=$(echo "$o" | grep -i -E "^FAIL ($m|$n):" | head -1 | cut -c1-160); [ -z "$f" ] || mt="$mt modtest=[$f]"; done; fi
    if [ -z "$W" ] && [ -z "$miss" ] && [ -z "$mt" ] && [ -n "$mods" ]; then echo "OK $p ($mods)${MODTEST:+ modtest}"; ok=$((ok+1)); elif [ -n "$mt" ]; then echo "FAIL $p mods=[$mods]$mt" | cut -c1-300; bad=$((bad+1)); else echo "FAIL $p mods=[$mods] missing=[$miss] warn=[$W]" | cut -c1-300; bad=$((bad+1)); fi
    $PM -y -q remove $p >/dev/null 2>&1
  done
done
echo "PECL_RPM_TEST_DONE ok=$ok fail=$bad noini=$noini"
