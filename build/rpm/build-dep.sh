#!/bin/bash
# Inside almalinux:<el>: rebuild a Remi dependency SRPM (not an SCL package) that Remi does not provide for this
# release. Only changes: Release "<n>" -> "<n>.1%{?dist}.cldn$CLDN_N" (default 1) and a %changelog entry. usage: <srpm file in /work/srpms>
SRPM=/work/srpms/$1; FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then OS=fc$FED; else OS=el$(rpm -E %rhel); fi; N=$(basename $1 .src.rpm); O=/work/out/$OS/deps/$N; rm -rf $O; mkdir -p $O
(
  set -ex
  if [ -n "$FED" ]; then dnf -y -q install dnf-plugins-core rpm-build python3; else dnf -y -q install dnf-plugins-core rpm-build epel-release; dnf config-manager --set-enabled crb; fi
  rpm -i --nosignature $SRPM; S=$(ls ~/rpmbuild/SPECS/*.spec)
  python3 - $S <<'PY'
import re, sys
p = sys.argv[1]; s = open(p, encoding='utf-8').read()
m = re.search(r'^(Release:\s*\S*?)%\{\?dist\}\s*$', s, re.M); assert m, 'Release line'
s = s[:m.start()] + '%s.1%%{?dist}.cldn%s' % (m.group(1), __import__('os').environ.get('CLDN_N', '1')) + s[m.end():]
s = re.sub(r'^%changelog\n', '%changelog\n* Sat Oct 24 2026 clouding.io build <soporte@clouding.io>\n- rebuild for this release (php-repos.clouding.io)\n' + __import__('os').environ.get('CLDN_NOTE', '') + '\n', s, count=1, flags=re.M)
open(p, 'w', encoding='utf-8').write(s)
PY
  # build-env (documented): rpm >= 4.20 (Fedora >= 43) rejects the obsolete %patchN spelling; same meaning as %patch -P N
  if [ -n "$FED" ] && grep -qE "^%patch[0-9]+" $S; then
    awk '{ if (match($0, /^%patch[0-9]+/)) { $0 = "%patch -P " substr($0, 7, RLENGTH - 6) substr($0, RLENGTH + 1) } print }' $S > $S.new && mv $S.new $S
    grep -nE "^%patch -P [0-9]+" $S | head -3; ! grep -qE "^%patch[0-9]" $S
  fi
  dnf -y builddep --define "vendeur remi" $S
  rpmbuild -ba --define "vendeur remi" --nocheck $S
  cp ~/rpmbuild/RPMS/*/*.rpm ~/rpmbuild/SRPMS/*.rpm $O/
) > $O/build.log 2>&1
echo $? > $O/build.exit
