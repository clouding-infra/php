#!/bin/bash
# Sourced by build-scl-el7-8x-v18.sh inside centos:6 for PHP >= 7.4 (Remi never built these for EL6), after the
# common EL<=7 spec edits and before builddep. Build-env adaptations (documented in the package %changelog), no PHP
# source changes:
#  - private OpenSSL 1.1.1k, libxml2 2.9.7, libxslt 1.1.32, libcurl 7.61.1, libpq 13.23 and static zlib 1.2.11 /
#    SQLite 3.26.0 inside this SCL only (php$V-cldn-libs, cldn-libs-el6.spec): EL6's own copies are too old
#  - bundled PCRE2, PHP's own crypt, no qdbm, no pdo_firebird (EL6 has no PCRE2, libxcrypt, qdbm or Firebird 3)
#  - httpd-filesystem is part of httpd on EL6
#  - php-fpm as a SysV service (EL6 has no systemd), as in Remi's PHP 7.3 EL6 packaging
#  - Apache httpd 2.2 layout (EL6), as in Remi's PHP 7.3 EL6 packaging
S=$1
sed -i -E 's/^(BuildRequires|Requires\(pre\)|Requires): +httpd-filesystem( >= [0-9.]+)?$/\1: httpd/' $S
! grep -q 'httpd-filesystem' $S
# (OpenSSL comes from the private 1.1.1k; EL6's openssl-devel 1.0.1e stays installed, its headers come after ours)
sed -i -E 's/^BuildRequires: openssl-devel >= 1\.0\.[12]$/BuildRequires: openssl-devel/' $S
grep -nE '^BuildRequires: openssl-devel' $S | sed 's/^/  el6 spec: /'
printf '%%_without_libpcre 1\n%%_without_libxcrypt 1\n%%_without_qdbm 1\n%%_without_firebird 1\n' > /etc/rpm/macros.zz-cldn-el6-74
if [ "$V" -ge 80 ]; then
  # build-env (documented): PHP >= 8.0 ext/enchant needs Enchant 2; EL6 only has Enchant 1.5 -> built without the
  # enchant extension (no php$V-php-enchant package), as pdo_firebird where Firebird 3 is missing
  echo '%_without_enchant 1' >> /etc/rpm/macros.zz-cldn-el6-74
  add_note "EL6 build-env: no enchant extension (PHP >= 8.0 needs Enchant 2, EL6 has 1.5)"
  # PHP >= 8.0 ext/gmp needs the GMP >= 5 API (mp_bitcnt_t); EL6 has 4.3.1 -> the private static GMP 6.1.2 of
  # php$V-cldn-libs (symbols hidden in gmp.so)
  [ "$(grep -c -- '--with-gmp=shared ' $S)" = 1 ]
  sed -i "s#--with-gmp=shared #--with-gmp=shared,/opt/remi/php$V/root/usr/gmp-static #" $S; grep -n -- '--with-gmp=' $S
  add_note "EL6 build-env: ext/sodium built against a private static libsodium 1.0.18 (EPEL 8 libsodium-1.0.18-9.el8; PHP 8.0 needs >= 1.0.15, EL6 has 1.0.14)"
  add_note "EL6 build-env: ext/gmp built against a private static GMP 6.1.2 (AlmaLinux 8 gmp-6.1.2-11.el8; EL6 has 4.3.1)"
  # (build log diagnostics only: show why a module fails Remi's %install load check; nothing changes in the packages)
  M='TESTCMD="$TESTCMD --define extension_dir=$RPM_BUILD_ROOT%{_libdir}/php/modules"'
  if grep -qF "$M" $S; then
    awk -v m="$M" '{ print } $0 == m { print "for cldnm in $RPM_BUILD_ROOT%{_libdir}/php/modules/*.so; do $TESTCMD --define extension=$(basename $cldnm) -m 2>&1 | grep -iE \"warning|error|undefined\" | sed \"s|^|  cldn module check $(basename $cldnm): |\" || :; done" }' $S > $S.new && mv $S.new $S
  fi
fi
if [ "$V" -ge 84 ]; then
  # build-env (documented, user request 2026-10-25): PHP >= 8.4 dropped Apache 2.2 support in its apache2handler; EL6
  # has httpd 2.2 -> php-cldn-apache22.patch restores the Apache 2.2 conditionals PHP 8.3 still had (unixd_config,
  # APLOG_USE_MODULE only where defined, configure check >= 2.2); applied after all other patches
  cp /work/php$V-cldn-apache22.patch ~/rpmbuild/SOURCES/php-cldn-apache22.patch
  $(command -v python3 || command -v python) - $S <<'PYA'
import io, re, sys
p = sys.argv[1]; s = io.open(p, encoding='utf-8').read()
n = max(int(x) for x in re.findall(r'^Patch(\d+):', s, re.M)) + 1
last = list(re.finditer(r'^Patch\d+:.*\n', s, re.M))[-1]
s = s[:last.end()] + '# clouding.io: Apache httpd 2.2 support for EL6 (restores the PHP 8.3 conditionals)\nPatch%d: php-cldn-apache22.patch\n' % n + s[last.end():]
a = re.search(r'^%prep\b.*\n', s, re.M).end(); b = re.search(r'^%build\b', s, re.M).start()
depth, pos, pend = 0, None, False
for m in re.finditer(r'^.*\n', s[a:b], re.M):
    l = m.group(0)
    if re.match(r'%if', l): depth += 1
    elif re.match(r'%endif', l): depth -= 1
    if re.match(r'%patch', l): pend = True
    if pend and depth == 0: pos, pend = a + m.end(), False
s = s[:pos] + '%%patch -P%d -p1 -b .cldnap22\n' % n + s[pos:]
io.open(p, 'w', encoding='utf-8').write(s); print('  el6: apache22 patch', n)
PYA
  grep -n 'cldnap22\|php-cldn-apache22' $S
  add_note "EL6 build-env: Apache httpd 2.2 support restored in the apache2handler SAPI (php-cldn-apache22.patch: the conditionals of PHP 8.3; PHP >= 8.4 requires httpd 2.4)"
fi
if [ "$V" -ge 83 ] && grep -q '^BuildRequires: pkgconfig(capstone)' $S; then
  # build-env (documented): PHP >= 8.3 opcache uses Capstone only to disassemble JIT code in debug output; EL6 has no
  # Capstone -> built without it (the JIT itself is unchanged)
  sed -i -e '/^BuildRequires: pkgconfig(capstone)/d' -e '/^ *--with-capstone \\$/d' $S; ! grep -q 'capstone' $S || grep -n capstone $S
  add_note "EL6 build-env: opcache without Capstone (only used to disassemble JIT code for debugging; EL6 has no Capstone)"
fi
sed 's/^/  el6 macro: /' /etc/rpm/macros.zz-cldn-el6-74
# rpm 4.8 has no %license, and defines %{license} from each package's License tag (PHP >= 8.4 specs: "PHP-3.01"),
# which overrides a %license -> %doc macro: the license files are listed with %doc in the spec itself
sed -i 's/^%license /%doc /' $S; ! grep -q '^%license' $S
# every package that links the private libraries requires php$V-cldn-libs explicitly (it does not provide the
# libxml2/libxslt/libcurl/libpq sonames of the system)
grep -q '^%package common$' $S
sed -i -E 's/^(%package common)$/\1\nRequires: %{?scl_prefix}cldn-libs%{?_isa}/' $S
sed -i -E '0,/^BuildRequires: /s//BuildRequires: %{?scl_prefix}cldn-libs-devel\nBuildRequires: /' $S
grep -nE 'cldn-libs' $S | sed 's/^/  el6 spec: /'
# the private libxml2/libxslt/libcurl/libpq sonames are satisfied by php$V-cldn-libs, never by EL6's older copies:
# rpm 4.8 has no %__requires_exclude, so its dependency generator is wrapped with the same filter (as %filter_setup does)
FR=$(rpm -E '%__find_requires'); [ -x "$FR" ]
{ echo '#!/bin/sh'; echo "$FR \"\$@\" | sed -e '/^lib\\(xml2\\|xslt\\|exslt\\|curl\\|pq\\)\\.so\\./d'"; } > /usr/local/bin/cldn-el6-find-requires
chmod +x /usr/local/bin/cldn-el6-find-requires; cat /usr/local/bin/cldn-el6-find-requires
cat >> /etc/rpm/macros.zz-cldn-el6-74 <<'MAC'
%_use_internal_dependency_generator 0
%__find_requires /usr/local/bin/cldn-el6-find-requires
MAC
tail -2 /etc/rpm/macros.zz-cldn-el6-74
grep -n 'filter_setup\|__find_requires' $S | sed 's/^/  el6 spec filter: /' || true
# (Remi's spec calls %{?filter_setup}, which on EL6 replaces the dependency generator outright: the same filter
# is therefore also added to his own filter list, right before that line)
[ "$(grep -c '^%{?filter_setup}$' $S)" = 1 ]
$(command -v python3 || command -v python) - $S <<'PYF'
import io, sys
p = sys.argv[1]; s = io.open(p, encoding='utf-8').read(); b = chr(92)
f = '%filter_from_requires /^lib' + b + '(xml2' + b + '|xslt' + b + '|exslt' + b + '|curl' + b + '|pq' + b + ')' + b + '.so' + b + './d\n'
s = s.replace('\n%{?filter_setup}\n', '\n' + f + '%{?filter_setup}\n', 1)
io.open(p, 'w', encoding='utf-8').write(s)
PYF
grep -n -B1 '^%{?filter_setup}$' $S | sed 's/^/  el6 spec filter: /'
# libgd 2.3.3: Remi's EL package name is gd3php; our EL6 rebuild of his gd-last (same 2.3.3 sources) keeps that name
sed -i -E 's/^BuildRequires: gd3php-devel( >= [0-9.]+)?$/BuildRequires: gd-last-devel\1/' $S
! grep -q 'gd3php' $S || grep -n 'gd3php' $S | sed 's/^/  el6 spec (gd3php left): /'
# EL6's krb5 1.10 and cyrus-sasl 2.1.23 ship no krb5.pc / krb5-gssapi.pc / libsasl2.pc: depend on the -devel packages,
# the .pc files are generated after builddep (el6-privlibs-pc.sh), as odbc.pc on EL7
sed -i -E 's/^BuildRequires: pkgconfig\(krb5(-gssapi)?\)$/BuildRequires: krb5-devel/; s/^BuildRequires: pkgconfig\(libsasl2\)$/BuildRequires: cyrus-sasl-devel/' $S
grep -nE '^BuildRequires: (gd-last-devel|krb5-devel|cyrus-sasl-devel)' $S | sed 's/^/  el6 spec: /'
! grep -qE 'pkgconfig\((krb5|krb5-gssapi|libsasl2)\)' $S
add_note "EL6 build-env: libgd 2.3.3 from our EL6 rebuild of Remi's gd-last (gd3php elsewhere); krb5.pc, krb5-gssapi.pc and libsasl2.pc generated for EL6's krb5 1.10 / cyrus-sasl 2.1.23 (they ship none)"
# EL6 has no systemd: php-fpm gets Remi's SysV init script and chkconfig scriptlets from his PHP 7.3 package (the
# with_systemd 0 branch his 7.3 spec still has), no --with-fpm-systemd (el6-fpm-sysv.py)
rpm2cpio $(ls /work/srpms/php73-php-*.src.rpm | head -1) | cpio -i --quiet --to-stdout php-fpm.init > ~/rpmbuild/SOURCES/php-fpm.init
grep -q '^# chkconfig: ' ~/rpmbuild/SOURCES/php-fpm.init
$(command -v python3 || command -v python) /work/el6-fpm-sysv.py $S
# EL6 has Apache httpd 2.2: Remi's httpd 2.2 layout from his PHP 7.3 spec (apxs in /usr/sbin, one conf.d file)
$(command -v python3 || command -v python) /work/el6-httpd22.py $S
add_note "EL6 build-env: Apache httpd 2.2 layout as in Remi's PHP 7.3 package (apxs in /usr/sbin, module and PHP settings in one conf.d file; httpd 2.2 has no conf.modules.d)"
add_note "EL6 build-env: php-fpm as a SysV service (no systemd on EL6): php-fpm.init and chkconfig/service scriptlets from Remi's PHP 7.3 package, without --with-fpm-systemd"
add_note "EL6 build-env: private OpenSSL 1.1.1k, libxml2 2.9.7, libxslt 1.1.32, libcurl 7.61.1, libpq 13.23 and static zlib 1.2.11 / SQLite 3.26.0 (php$V-cldn-libs, AlmaLinux 8 sources), bundled PCRE2, internal crypt, no qdbm, no pdo_firebird, httpd instead of httpd-filesystem"
