#!/bin/bash
# Inside almalinux:<el>: rebuild Remi's php-pecl-<ext> SRPM for one of our SCL PHPs (Remi never built it for this
# release). Only changes: Release "<n>" -> "<n>.1%{?dist}.cldn$CLDN_N" (default 1) and a %changelog entry. usage: <XY> <srpm file in /work/srpms>
V=$1; SRPM=/work/srpms/$2; FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then OS=fc$FED; else OS=el$(rpm -E %rhel); fi; N=$(basename $2 .src.rpm); O=/work/out/$OS/php$V-pecl/$N; rm -rf $O; mkdir -p $O
(
  set -ex
  if [ -n "$FED" ]; then dnf -y -q install dnf-plugins-core rpm-build scl-utils-build createrepo_c python3; dnf -y -q install https://rpms.remirepo.net/fedora/remi-release-$FED.rpm; dnf config-manager setopt remi.enabled=1 2>/dev/null || dnf config-manager --set-enabled remi
  else dnf -y -q install dnf-plugins-core rpm-build scl-utils-build epel-release createrepo_c; dnf -y -q install https://rpms.remirepo.net/enterprise/remi-release-$(rpm -E %rhel).rpm; dnf config-manager --set-enabled remi-safe remi crb; fi
  # (our php$V build plus the pear/pecl packages already rebuilt for it)
  mkdir -p /r; cp /work/out/$OS/php$V/*.rpm /r/; cp /work/out/$OS/php$V-pecl/*/*.rpm /r/ 2>/dev/null || true; cp /work/out/$OS/deps/*/*.rpm /r/ 2>/dev/null || true; rm -f /r/*debug* /r/*.src.rpm; createrepo_c -q /r
  printf '[cldnlocal]\nname=local php%s\nbaseurl=file:///r\ngpgcheck=0\npriority=1\n' $V > /etc/yum.repos.d/cldnlocal.repo
  # bootstrap (throwaway container only): php$V-php-common/-devel require the pecl packages built here, so install
  # their other dependencies normally and the three packages themselves with --nodeps
  B="$(ls /r/php$V-php-common-[0-9]*.rpm /r/php$V-php-cli-[0-9]*.rpm /r/php$V-php-devel-[0-9]*.rpm)"
  dnf -y -q install php$V-build php$V-runtime $(rpm -qpR $B | grep -vE "^(rpmlib|/|config\(|php$V-php-(common|cli|devel|pecl-))" | awk '{print $1}' | sort -u)
  # (our own build outputs, not signed until publishing: rpm >= 6 (Fedora >= 45) would refuse them; digests still checked)
  rpm -i --nodeps --nosignature $B
  rpm -i --nosignature $SRPM; S=$(ls ~/rpmbuild/SPECS/*.spec)
  if [ -n "$FED" ] && [ "$V" -lt 70 ]; then export CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE\n}- Fedora $FED build-env: configure run with SED=/usr/bin/sed preset (PHP 5.6 phpize macros use \$SED before Fedora's libtool sets it: no header files were installed)"; fi
  python3 - $S <<'PY'
import re, sys
p = sys.argv[1]; s = open(p, encoding='utf-8').read()
m = re.search(r'^Release:\s*(\d+)%\{\?dist\}', s, re.M); assert m, 'Release line'
s = s[:m.start()] + 'Release: %s.1%%{?dist}.cldn%s' % (m.group(1), __import__('os').environ.get('CLDN_N', '1')) + s[m.end():]
s = re.sub(r'^%changelog\n', '%changelog\n* Sat Oct 24 2026 clouding.io build <soporte@clouding.io>\n- rebuild for this release (php-repos.clouding.io)\n' + __import__('os').environ.get('CLDN_NOTE', '') + '\n', s, count=1, flags=re.M)
open(p, 'w', encoding='utf-8').write(s)
PY
  # %vendeur remi = Remi's own build setting (e.g. php-pecl-zip then uses his remi-libzip in /opt/remi/libzip)
  dnf -y builddep --define "scl php$V" --define "_scl_prefix /opt/remi" --define "vendeur remi" $S
  if [ -n "$FED" ] && [ "$V" -lt 70 ]; then
    # build-env (documented): PHP 5.6's phpize macros (PHP_INSTALL_HEADERS, PHP_RUN_ONCE) use $SED before the libtool
    # of Fedora >= 43 sets it, so the extension's header files were silently not installed: SED preset for configure
    export SED=/usr/bin/sed
  fi
  rpmbuild -ba --define "scl php$V" --define "_scl_prefix /opt/remi" --define "vendeur remi" --nocheck $S
  cp ~/rpmbuild/RPMS/*/*.rpm ~/rpmbuild/SRPMS/*.rpm $O/
) > $O/build.log 2>&1
echo $? > $O/build.exit
