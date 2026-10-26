#!/bin/bash
# Inside almalinux:<el> / centos:7 / centos:6: rebuild a Remi SCL php SRPM (phpXY-php) for this EL release.
# PHP 5.6-7.3 also get Sury's php2shell backport (Avoid-state-corruption-via-bailout, CVE-2026-109618/109619);
# Remi's 7.4-8.5 sources already contain the fix. usage: build-scl.sh <XY e.g. 73>
# Only changes: [one added PatchNNNN + its %patch line], Release "<n>" -> "<n>.1%{?dist}.cldn1", %changelog entry.
V=$1; D=$(echo $V | sed 's/./&./')
# Fedora (gaps Remi does not build, e.g. PHP < 7.4 on Fedora >= 43): same build path as EL10 (dnf, OpenSSL 3,
# GCC >= 14), Remi's Fedora repository, output in out/fc<N>
FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then EL=10; OS=fc$FED; export CLDN_OSNAME="Fedora $FED"; else EL=$(rpm -E %rhel); OS=el$EL; fi
O=/work/out/$OS/php$V; rm -rf $O; mkdir -p $O
[ "$EL" = 7 ] && [ "$V" -ge 84 ] && export EL7_8X=1
[ "$EL" = 7 ] && [ "$V" -ge 74 ] && [ "$V" -lt 84 ] && export EL7_ICU73=1
export PHPV=$V
export LANG=C.UTF-8
PATCH=/work/php2shell/php$D-avoid-state-corruption-via-bailout.patch
(
  set -ex
  if [ -n "$FED" ]; then
    dnf -y -q install dnf-plugins-core rpm-build scl-utils-build gnupg2 patch python3 createrepo_c
    dnf -y -q install https://rpms.remirepo.net/fedora/remi-release-$FED.rpm
    dnf config-manager setopt remi.enabled=1 2>/dev/null || dnf config-manager --set-enabled remi
    # Remi dependencies that Remi does not build for this release, rebuilt by us
    if ls /work/out/$OS/deps/*/*.rpm >/dev/null 2>&1; then
      mkdir -p /deps; cp /work/out/$OS/deps/*/*.rpm /deps/; rm -f /deps/*.src.rpm; createrepo_c -q /deps
      printf '[cldndeps]\nname=clouding.io rebuilt deps\nbaseurl=file:///deps\ngpgcheck=0\n' > /etc/yum.repos.d/cldndeps.repo
    fi
    PM=dnf; BUILDDEP="dnf -y -q builddep"
  elif [ "$EL" = 6 ]; then
    # EOL release, and Remi removed EL6: archive repos (el6-repos.sh) plus every Remi dependency rebuilt by us
    . /work/el6-repos.sh
    yum -y -q install rpm-build scl-utils-build yum-utils gnupg2 patch python tar xz createrepo
    # build-env (documented): EL6's m4/Autoconf/Automake are too old for current sources; in this throwaway container
    # they are replaced by our build-only rebuilds of EL7's m4 1.4.16 / autoconf 2.69 / automake 1.13.4 (never published)
    if ls /work/out/el6/buildtools/*/*.rpm >/dev/null 2>&1; then
      mkdir -p /btools; cp /work/out/el6/buildtools/*/*.rpm /btools/; rm -f /btools/*.src.rpm /btools/*-debuginfo-*; createrepo -q /btools
      printf '[cldnbtools]\nname=clouding.io EL6 build-only tools\nbaseurl=file:///btools\ngpgcheck=0\n' > /etc/yum.repos.d/cldnbtools.repo
      yum -y -q install m4 autoconf automake libtool; yum -y -q update m4 autoconf automake patch; autoconf --version | head -1; patch --version | head -1
    fi
    if ls /work/out/el6/deps/*/*.rpm >/dev/null 2>&1; then
      mkdir -p /deps; cp /work/out/el6/deps/*/*.rpm /deps/; rm -f /deps/*.src.rpm; createrepo -q /deps
      printf '[cldndeps]\nname=clouding.io rebuilt deps\nbaseurl=file:///deps\ngpgcheck=0\n' > /etc/yum.repos.d/cldndeps.repo
    fi
    # build-env (documented): rpm 4.8 lacks these newer standard macros; same definitions as in later rpm releases
    printf '%%license %%doc\n%%make_build %%{__make} %%{?_smp_mflags}\n%%make_install %%{__make} install DESTDIR=%%{?buildroot} INSTALL="install -p"\n' > /etc/rpm/macros.zz-cldn-el6
    # (EL6 yum-builddep has no --define: evaluate the spec into a source RPM with the same defines, then builddep that)
    builddep_el6() { local srpm; srpm=$(rpmbuild -bs --nodeps "$@" | sed -n 's/^Wrote: //p' | tail -1); [ -f "$srpm" ]; yum-builddep -y "$srpm"; }
    PM=yum; BUILDDEP=builddep_el6; export CLDN_EL6=1
  elif [ "$EL" -le 7 ]; then
    # EOL release: point the base, SCL and EPEL repos at the archives
    # (kernel.org's copy of the CentOS archive: vault.centos.org intermittently answers 403 to yum)
    VAULT=https://archive.kernel.org/centos-vault/7.9.2009
    sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/\$releasever|baseurl=$VAULT|" /etc/yum.repos.d/CentOS-*.repo
    rm -f /etc/yum.repos.d/CentOS-Sources.repo /etc/yum.repos.d/CentOS-Vault.repo /etc/yum.repos.d/CentOS-Media.repo  # source repos still point at vault.centos.org (403) and are not needed
    yum -y -q install epel-release yum-utils
    sed -i -e 's|^metalink=|#metalink=|' -e 's|^#baseurl=http://download.fedoraproject.org/pub/epel|baseurl=https://archives.fedoraproject.org/pub/archive/epel|' /etc/yum.repos.d/epel*.repo
    yum -y -q install centos-release-scl
    sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/7|baseurl=$VAULT|" /etc/yum.repos.d/CentOS-SCLo*.repo
    # (idempotent: several builds can run one after another in the same container)
    rpm -q remi-release >/dev/null 2>&1 || yum -y -q install https://rpms.remirepo.net/enterprise/remi-release-$EL.rpm
    yum-config-manager -q --enable remi-safe remi >/dev/null
    # every remaining vault.centos.org address (incl. the -source sections yum-builddep enables) -> kernel.org copy
    sed -i -e "s|http://vault.centos.org/centos/7|$VAULT|g" -e "s|http://vault.centos.org/centos/\$releasever|$VAULT|g" /etc/yum.repos.d/*.repo
    ! grep -l 'vault.centos.org' /etc/yum.repos.d/*.repo
    PM=yum; yum -y -q install rpm-build scl-utils-build gnupg2 patch python3
    BUILDDEP="yum-builddep -y -q"
  else
    dnf -y -q install dnf-plugins-core rpm-build scl-utils-build gnupg2 patch epel-release
    dnf -y -q install https://rpms.remirepo.net/enterprise/remi-release-$EL.rpm
    dnf config-manager --set-enabled remi-safe remi powertools 2>/dev/null || dnf config-manager --set-enabled remi-safe remi crb
    # Remi dependencies that Remi does not build for this release, rebuilt by us (build-dep-el.sh, e.g. icu69 on EL10)
    if ls /work/out/el$EL/deps/*/*.rpm >/dev/null 2>&1; then
      dnf -y -q install createrepo_c; mkdir -p /deps; cp /work/out/el$EL/deps/*/*.rpm /deps/; rm -f /deps/*.src.rpm; createrepo_c -q /deps
      printf '[cldndeps]\nname=clouding.io rebuilt deps\nbaseurl=file:///deps\ngpgcheck=0\n' > /etc/yum.repos.d/cldndeps.repo
    fi
    PM=dnf; BUILDDEP="dnf -y -q builddep"
  fi
  # unpack a source RPM into ~/rpmbuild (rpm2cpio: EL7's rpm cannot "rpm -i" Remi's current SRPMs, which carry
  # rich dependencies; the SRPM signatures were verified with Remi's 2026 key on EL10)
  unpack_srpm() { mkdir -p ~/rpmbuild/SOURCES ~/rpmbuild/SPECS; (cd ~/rpmbuild/SOURCES && rpm2cpio "$1" | cpio -idm --quiet); mv ~/rpmbuild/SOURCES/*.spec ~/rpmbuild/SPECS/; }
  # build-env (documented): rpm < 4.12 (EL7) has no weak dependencies; drop the optional Recommends/Suggests/
  # Supplements/Enhances hints (hard Requires are untouched)
  el7_spec() { [ "$EL" -le 7 ] || return 0; grep -nE '^(Recommends|Suggests|Supplements|Enhances):' "$1" | sed 's/^/  dropping weak dep: /' || true; sed -i -E '/^(Recommends|Suggests|Supplements|Enhances):/d' "$1"
    # %prep deletes some OpenSSL-3-only test files that do not exist with EL7's settings: tolerate missing tests
    sed -i -E 's#^rm (ext/[^ ]+/tests/[^ ]+\.phpt)$#rm -f \1#' "$1"; }
  rm -rf ~/rpmbuild
  if [ "$EL" = 7 ] && [ "$V" -ge 84 ]; then
    # build-env (documented): EL7's libxml2 2.9.1 / curl 7.29 are too old for
    # PHP >= 8.4 -> private libxml2 2.9.7 / libxslt 1.1.32 / libcurl 7.61.1 inside this SCL only (cldn-libs.spec); built before the SCL metapackage, whose
    # build macros make rpm loop on this spec's dependency filters, and installed once the runtime exists
    mkdir -p ~/rpmbuild/SOURCES ~/rpmbuild/SPECS; cp /work/el7-privlibs/*-patched.tar.gz ~/rpmbuild/SOURCES/; cp /work/cldn-libs.spec ~/rpmbuild/SPECS/
    yum -y -q install tcl gcc make zlib-devel xz-devel openssl11-devel libidn2-devel krb5-devel
    rpmbuild -ba --define "scl_php php$V" ~/rpmbuild/SPECS/cldn-libs.spec
    mkdir -p /tmp/cldnlibs $O; cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-*.rpm /tmp/cldnlibs/; cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-*.rpm ~/rpmbuild/SRPMS/php$V-cldn-libs-*.rpm $O/; rm -rf ~/rpmbuild
  elif [ "$EL" = 6 ] && [ "$V" -ge 74 ]; then
    # build-env (documented): EL6's OpenSSL 1.0.1e, libxml2 2.7.6, curl 7.19, libpq 8.4, zlib 1.2.3 and SQLite 3.6.20
    # are too old for PHP >= 7.4 -> private copies inside this SCL only (cldn-libs-el6.spec, AlmaLinux 8 sources).
    # The -devel package is build-only (not published): only the runtime package and the source RPM are kept.
    mkdir -p ~/rpmbuild/SOURCES ~/rpmbuild/SPECS; cp /work/el7-privlibs/*-patched.tar.gz ~/rpmbuild/SOURCES/; cp /work/cldn-libs-el6.spec ~/rpmbuild/SPECS/
    yum -y -q install redhat-rpm-config tcl gcc make perl zlib-devel xz-devel krb5-devel devtoolset-9-gcc
    (set +x; . /opt/rh/devtoolset-9/enable; set -x; rpmbuild -ba --define "scl_php php$V" ~/rpmbuild/SPECS/cldn-libs-el6.spec)
    mkdir -p /tmp/cldnlibs $O; cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-*.rpm /tmp/cldnlibs/; cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-1-*.rpm ~/rpmbuild/SRPMS/php$V-cldn-libs-*.rpm $O/; rm -rf ~/rpmbuild
  elif [ -n "$FED" ] && [ "$V" -lt 74 ] && [ "$(dnf -q repoquery --latest-limit 1 --qf '%{version}\n' libxml2-devel 2>/dev/null | awk -F. 'NR==1{print ($1*100+$2 >= 214)}')" = 1 ]; then
    # build-env (documented): Fedora >= 45 ships libxml2 2.15, whose API PHP < 7.4 does not build against -> private
    # libxml2 2.9.7 / libxslt 1.1.32 inside this SCL only (cldn-libs-fc.spec, AlmaLinux 8 sources). The -devel package
    # is build-only (not published): only the runtime package and the source RPM are kept.
    FCXML=1
    mkdir -p ~/rpmbuild/SOURCES ~/rpmbuild/SPECS; cp /work/el7-privlibs/libxml2-*-patched.tar.gz /work/el7-privlibs/libxslt-*-patched.tar.gz ~/rpmbuild/SOURCES/; cp /work/cldn-libs-fc.spec ~/rpmbuild/SPECS/
    dnf -y -q install gcc make zlib-devel xz-devel
    rpmbuild -ba --define "scl_php php$V" ~/rpmbuild/SPECS/cldn-libs-fc.spec
    mkdir -p /tmp/cldnlibs $O; cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-*.rpm /tmp/cldnlibs/; cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-1-*.rpm ~/rpmbuild/SRPMS/php$V-cldn-libs-*.rpm $O/; rm -rf ~/rpmbuild
  fi
  # Remi SCL layout: prefix /opt/remi (from php$V-build macros), never the generic /opt/rh default
  if ! $PM -y -q install php$V-build php$V-runtime; then
    # no phpXY-runtime/-build for this release (e.g. 8.4/8.5 on EL7): build Remi's phpXY SCL metapackage first
    META=$(ls /work/srpms/php$V-$D-*.remi.src.rpm | head -1); unpack_srpm "$META"; MS=$(ls ~/rpmbuild/SPECS/php$V.spec); el7_spec $MS
    # Remi's build environment defines scl_vendor=remi; without it the -build macros file got "rh" (or a self-reference
    # on old rpm) instead of /opt/remi. Release bumped so the corrected metapackage supersedes the earlier one.
    sed -i -E "s/^(Release:[[:space:]]*[0-9]+)%\{\?dist\}/\1.1%{?dist}.cldn${CLDN_N:-1}/" $MS; grep -n '^Release' $MS
    # (after the LAST %changelog line: Remi's meta spec has an empty stray %changelog before %files syspaths)
    CL=$(grep -n '^%changelog' $MS | tail -1 | cut -d: -f1)
    EL6META=""
    if [ "$EL" = 6 ] && grep -q '^%files runtime -f filesystem' $MS; then
      # build-env (documented): EL6's scl-utils 20120927 %scl_install does not write the "filesystem" file list of
      # scl-utils 2.x; the runtime directories are listed by %scl_files, which the same %files section already uses
      sed -i 's/^%files runtime -f filesystem$/%files runtime/' $MS; EL6META="\n- EL6 build-env: %files runtime without the scl-utils 2.x 'filesystem' list (EL6 scl-utils lists the tree via %scl_files)"
    fi
    if [ "$EL" = 6 ] && grep -qE '^Requires.*(/usr/bin|%\{_root_bindir\})/(grep|sed)' $MS; then
      # build-env (documented): EL6 has no merged /usr: grep and sed are /bin/grep and /bin/sed
      sed -i -E '/^Requires/ s#(/usr/bin|%\{_root_bindir\})/(grep|sed)#/bin/\2#g' $MS; grep -nE '^Requires.*/bin/(grep|sed)' $MS; EL6META="$EL6META\n- EL6 build-env: scriptlet dependencies on /bin/grep and /bin/sed (no merged /usr on EL6)"
    fi
    if [ -n "$FED" ] && grep -qE '^Requires\(post\): %\{_root_sbindir\}/selinuxenabled$' $MS; then
      # build-env (documented): Fedora >= 42 merged /usr/sbin into /usr/bin and dnf5 does not load file lists by default:
      # selinuxenabled is required as /usr/bin/selinuxenabled, exactly as in Remi's current Fedora runtime packages
      sed -i 's#^Requires(post): %{_root_sbindir}/selinuxenabled$#Requires(post): %{_root_bindir}/selinuxenabled#' $MS; grep -n 'selinuxenabled' $MS
      EL6META="$EL6META\n- $CLDN_OSNAME build-env: scriptlet dependency on /usr/bin/selinuxenabled (merged /usr/sbin), as in Remi's current Fedora runtime packages"
    fi
    sed -i "${CL}a * $(LC_ALL=C date +'%a %b %d %Y') clouding.io build <soporte@clouding.io>\n- rebuild for this release (php-repos.clouding.io): scl_vendor remi, maintainer address soporte@clouding.io${EL6META}\n" $MS
    $BUILDDEP $MS; rpmbuild -ba --define "_scl_prefix /opt/remi" --define "scl_vendor remi" $MS
    rpm2cpio ~/rpmbuild/RPMS/*/php$V-build-*.rpm | cpio -i --to-stdout --quiet '*macros.php*-config' | grep -E '^%_scl_prefix[[:space:]]+/opt/remi$'
    $PM -y -q install ~/rpmbuild/RPMS/*/php$V-runtime-*.rpm ~/rpmbuild/RPMS/*/php$V-build-*.rpm
    mkdir -p $O; cp ~/rpmbuild/RPMS/*/php$V-*.rpm ~/rpmbuild/SRPMS/php$V-$D-*.rpm $O/; rm -rf ~/rpmbuild
  fi
  if [ -d /tmp/cldnlibs ]; then yum -y -q install /tmp/cldnlibs/php$V-cldn-libs-*.rpm; fi
  if [ "$EL" -le 7 ] && [ "$V" -ge 83 ]; then
    # build-env (documented): glibc 2.17 string2.h makes strncmp() a macro under -O2, which breaks PHP >= 8.3
    # ext/ffi calls like strncmp(s, ZEND_STRL("x")); -D__NO_STRING_INLINES only disables that inline macro
    echo "%optflags $(rpm -E %optflags) -D__NO_STRING_INLINES" > /etc/rpm/macros.zz-cldn-el7-cflags; rpm -E %optflags
  fi
  # build-env (documented): GCC 14 (EL10) turns several old warnings into errors (incompatible pointer types,
  # int-conversion, implicit declarations); PHP < 7.4 predates that, so they stay warnings as with older GCC
  GCC14_FLAGS=""
  if [ "$EL" -ge 10 ] && [ "$V" -lt 74 ]; then
    GCC14_FLAGS="-Wno-error=incompatible-pointer-types -Wno-error=int-conversion -Wno-error=implicit-function-declaration -Wno-error=implicit-int"
    # (GCC >= 15, Fedora >= 42, defaults to C23, where bool/true/false are keywords: PHP < 7.4 is built as GNU C17)
    if [ -n "$FED" ]; then GCC14_FLAGS="$GCC14_FLAGS -std=gnu17"; fi
    echo "%optflags $(rpm -E %optflags) $GCC14_FLAGS" > /etc/rpm/macros.zz-cldn-el10-cflags; rpm -E %optflags
    export CLDN_GCC14=1
  fi
  if [ "$EL" -le 7 ]; then unpack_srpm /work/srpms/php$V-php-*.src.rpm; el7_spec ~/rpmbuild/SPECS/php.spec; else rpm -i --nosignature /work/srpms/php$V-php-*.src.rpm; fi
  # build-env (documented): Remi applies his ICU >= 62 compatibility patch (PatchN *-icu62.patch) only on EL >= 7,
  # because EL6 had ICU 4.2 then; our EL6 builds use the rebuilt ICU 69, so EL6 needs that same patch
  if [ "$EL" = 6 ] && [ "$V" -lt 71 ]; then
    python - ~/rpmbuild/SPECS/php.spec <<'PY'
import re, sys, io
p = sys.argv[1]; s = io.open(p, encoding='utf-8').read()
pat = re.compile(r'^%if 0%\{\?fedora\} >= 29 \|\| 0%\{\?rhel\} >= 7\n(%patch -P\d+ -p1 -b \.icu62\n)', re.M)
assert len(pat.findall(s)) == 1, 'icu62 condition'
s = pat.sub(lambda m: '%if 0%{?fedora} >= 29 || 0%{?rhel} >= 6\n' + m.group(1), s)
io.open(p, 'w', encoding='utf-8').write(s)
PY
    grep -n -B1 '\.icu62$' ~/rpmbuild/SPECS/php.spec; export CLDN_EL6_ICU62=1
  fi
  if [ -n "$GCC14_FLAGS" ]; then
    # (as on EL7: put the flags into the spec's own CFLAGS line too, %%optflags does not reach every compile)
    sed -i "s/^CFLAGS=\"\$RPM_OPT_FLAGS /CFLAGS=\"\$RPM_OPT_FLAGS $GCC14_FLAGS /" ~/rpmbuild/SPECS/php.spec
    grep -n "^CFLAGS=.*incompatible-pointer-types" ~/rpmbuild/SPECS/php.spec
  fi
  if [ "$EL" -le 7 ] && [ "$V" -ge 83 ]; then
    # (the %%optflags macro does not reach every compile; put the flag into the spec's own CFLAGS line too)
    sed -i 's/^CFLAGS="\$RPM_OPT_FLAGS -fno-strict-aliasing/CFLAGS="$RPM_OPT_FLAGS -D__NO_STRING_INLINES -fno-strict-aliasing/' ~/rpmbuild/SPECS/php.spec
    grep -n '^CFLAGS=.*-D__NO_STRING_INLINES' ~/rpmbuild/SPECS/php.spec
  fi
  grep -rq "_scl_prefix /opt/remi" /etc/rpm/ || echo "%_scl_prefix /opt/remi" > /etc/rpm/macros.zz-cldn-scl-prefix
  S=~/rpmbuild/SPECS/php.spec
  # add_note "<text>": add "- <text>" to our own (first) changelog entry, for build-env adaptations decided after it
  # was written (works with Python 2.6 on EL6)
  add_note() { $(command -v python3 || command -v python) - "$S" "$1" <<'PYN'
import sys, io, re
p, t = sys.argv[1], sys.argv[2]; s = io.open(p, encoding='utf-8').read()
m = re.compile(r'^\* .*clouding\.io build <soporte@clouding\.io>.*\n(- .*\n(  .*\n)*)*', re.M).search(s)
assert m, 'own changelog entry'
s = s[:m.end()] + '- ' + t + '\n' + s[m.end():]
io.open(p, 'w', encoding='utf-8').write(s)
PYN
  }
  if [ -f "$PATCH" ]; then cp "$PATCH" ~/rpmbuild/SOURCES/php-cldn-php2shell-bailout.patch; ADDPATCH=1; else ADDPATCH=0; fi
  # EL >= 9 ships only OpenSSL 3: PHP < 7.4 gets Ondrej Sury's "Add minimal OpenSSL 3.0 patch" (from his noble build)
  if [ "$EL" -ge 9 ] && [ "$V" -lt 74 ]; then
    OSSL3=$(ls /work/sury-noble/d$D/debian/patches/*-Add-minimal-OpenSSL-3.0-patch.patch); cp "$OSSL3" ~/rpmbuild/SOURCES/php-cldn-openssl3.patch
    export CLDN_OSSL3="$(basename $OSSL3)"
  fi
  $(command -v python3 || command -v python || echo /usr/libexec/platform-python) - $S $ADDPATCH <<'PY'
import re, sys
p, addpatch = sys.argv[1], sys.argv[2] == '1'
import io
s = io.open(p, encoding='utf-8').read()   # explicit: EL7 has no UTF-8 locale (Python would default to ASCII)
import os
note = '- rebuild for this release (php-repos.clouding.io)'
if os.environ.get('EL7_8X'):
    note += '\n- EL7 build-env: devtoolset-11 GCC, bundled PCRE2, internal crypt, no qdbm, ICU 73, OpenSSL 1.1.1 (EPEL openssl11), httpd instead of httpd-filesystem, unixODBC-devel, private libxml2 2.9.7/libxslt 1.1.32/libcurl 7.61.1 (php-cldn-libs), static zlib 1.2.11, no pdo_firebird'
elif os.environ.get('CLDN_EL6'):
    note += '\n- EL6 build-env: devtoolset-9 GCC; Remi icu69, gd-last, oniguruma5php, libsodium-last and EPEL7 argon2 rebuilt for EL6'
    if os.environ.get('CLDN_EL6_ICU62'): note += '\n- EL6 build-env: Remi ICU 62+ compatibility patch also applied on EL6 (built against ICU 69)'
elif os.environ.get('EL7_ICU73'):
    note += '\n- EL7 build-env: devtoolset-11 GCC, ICU 73 (Remi libicu73) instead of 74'
    if int(os.environ.get('PHPV', '0')) >= 82: note += ', OpenSSL 1.1.1 (EPEL openssl11)'
def patch_pos(s):
    # after the last %patch of %prep, but never inside an %if block (Remi's php72 spec ends its patch list
    # with "%if %{with_libpcre}" ... %endif, which is false for these builds: the patch would be skipped)
    a = re.search(r'^%prep\b.*\n', s, re.M).end(); b = re.search(r'^%build\b', s, re.M).start()
    depth, pos, pend = 0, None, False
    for m in re.finditer(r'^.*\n', s[a:b], re.M):
        l = m.group(0)
        if re.match(r'%if', l): depth += 1
        elif re.match(r'%endif', l): depth -= 1
        if re.match(r'%patch', l): pend = True
        if pend and depth == 0: pos, pend = a + m.end(), False
    assert pos is not None, 'no %patch at depth 0'
    return pos
if addpatch:
    nums = [int(n) for n in re.findall(r'^Patch(\d+):', s, re.M)]; n = max(nums) + 1
    last = list(re.finditer(r'^Patch\d+:.*\n', s, re.M))[-1]
    s = s[:last.end()] + '# clouding.io: Sury backport, php2shell CVE-2026-109618/109619 (Avoid state corruption via bailout)\nPatch%d: php-cldn-php2shell-bailout.patch\n' % n + s[last.end():]
    lp = patch_pos(s)
    s = s[:lp] + '%%patch -P%d -p1 -b .cldnbailout\n' % n + s[lp:]
    note = '- php2shell CVE-2026-109618/109619: Avoid state corruption via bailout\n  (backport from Ondrej Sury, php-repos.clouding.io)'
    print('patch', n)
if os.environ.get('CLDN_OSSL3'):
    nums = [int(n) for n in re.findall(r'^Patch(\d+):', s, re.M)]; n = max(nums) + 1
    last = list(re.finditer(r'^Patch\d+:.*\n', s, re.M))[-1]
    s = s[:last.end()] + '# clouding.io: OpenSSL 3.0 support, Ondrej Sury %s (noble build)\nPatch%d: php-cldn-openssl3.patch\n' % (os.environ['CLDN_OSSL3'], n) + s[last.end():]
    lp = patch_pos(s)
    s = s[:lp] + '%%patch -P%d -p1 -b .cldnossl3\n' % n + s[lp:]
    note += '\n- build with OpenSSL 3.0: minimal OpenSSL 3.0 patch (backport from Ondrej Sury)'
if os.environ.get('CLDN_GCC14'):
    note += '\n- ' + os.environ.get('CLDN_OSNAME', 'EL10') + ' build-env: GCC 14+ errors for incompatible pointer types, int-conversion and implicit declarations kept as warnings' + (' (C code built as GNU C17)' if os.environ.get('CLDN_OSNAME', '').startswith('Fedora') else '')
    print('openssl3 patch', n)
m = re.search(r'^Release:\s*(\d+)%\{\?dist\}', s, re.M); assert m, 'Release line'
s = s[:m.start()] + 'Release: %s.1%%{?dist}.cldn%s' % (m.group(1), os.environ.get('CLDN_N', '1')) + s[m.end():]
if os.environ.get('CLDN_NOTE'): note += '\n' + os.environ['CLDN_NOTE']
s = re.compile(r'^%changelog\n', re.M).sub(lambda m: '%changelog\n* ' + __import__('time').strftime('%a %b %d %Y') + ' clouding.io build <soporte@clouding.io>\n' + note + '\n\n', s, count=1)   # (Python 2.6 on EL6: no flags=)
io.open(p, 'w', encoding='utf-8').write(s)
PY
  EL7_8X_WITHOUT=""
  if [ "$EL" = 7 ] && [ "$V" -ge 84 ]; then . /work/el7-php8x-prep7.sh $S
  elif [ "$EL" -le 7 ] && [ "$V" -ge 74 ]; then
    # build-env (documented): Remi's current specs ask for ICU >= 74; EL7 has Remi's libicu73 (PHP needs >= 50)
    if [ "$EL" = 6 ]; then   # (EL6: our rebuilt Remi icu69, already in the local deps repo)
      sed -i -E 's/^(BuildRequires: pkgconfig\(icu-(i18n|io|uc)\) +)>= 74$/\1>= 69/' $S
      # build-env (documented): EL6 names Berkeley DB (dba extension) db4-devel
      if grep -q '^BuildRequires: libdb-devel' $S; then sed -i 's/^BuildRequires: libdb-devel/BuildRequires: db4-devel/' $S; add_note "EL6 build-env: Berkeley DB from db4-devel (EL6 package name)"; fi
    else sed -i -E 's/^(BuildRequires: pkgconfig\(icu-(i18n|io|uc)\) +)>= 74$/\1>= 73/' $S; yum -y -q install libicu73-devel; fi
    grep -nE 'icu-(i18n|io|uc)' $S | sed 's/^/  el7 spec: /'
    if grep -q '^BuildRequires: pkgconfig(odbc)$' $S; then
      # build-env (documented): unixODBC 2.3.1 (EL7) ships no odbc.pc: depend on the package, generate the .pc
      sed -i -E 's/^BuildRequires: pkgconfig\(odbc\)$/BuildRequires: unixODBC-devel/' $S; yum -y -q install unixODBC-devel
      pkg-config --exists odbc || printf 'prefix=/usr\nexec_prefix=${prefix}\nlibdir=${exec_prefix}/lib64\nincludedir=${prefix}/include\n\nName: odbc\nDescription: unixODBC (generated for the build by php-repos.clouding.io)\nVersion: %s\nLibs: -L${libdir} -lodbc\nCflags: -I${includedir}\n' "$(rpm -q --qf '%{VERSION}' unixODBC-devel)" > /usr/lib64/pkgconfig/odbc.pc
      echo "  el7: odbc.pc $(pkg-config --modversion odbc)"
    fi
    if [ "$EL" = 7 ] && [ "$V" -ge 82 ]; then
      # build-env (documented): PHP >= 8.2 needs the OpenSSL 1.1 API; EL7 has 1.0.2 -> EPEL openssl11 (1.1.1k)
      sed -i -E 's/^(BuildRequires: openssl-devel) >= 1\.0\.2$/\1 >= 1.0.2\nBuildRequires: openssl11-devel/' $S
      grep -q '^BuildRequires: openssl11-devel' $S
      yum -y -q install openssl11-devel
      # (the SCL spec resets PKG_CONFIG_PATH: generated openssl/libssl/libcrypto .pc files point at the 1.1.1
      # headers/libraries only; the packages then depend on libssl.so.1.1 = EPEL openssl11-libs)
      :  # (the openssl11 .pc override is applied after the build dependencies are installed, see below)
      echo "  el7: openssl for the build: $(pkg-config --modversion openssl)"
    fi
  fi
  if [ "$EL" = 6 ] && [ "$V" -ge 74 ]; then . /work/el6-php74-prep.sh $S; fi
  if [ -n "$FCXML" ]; then . /work/fc-privxml-prep.sh $S; fi
  if [ -n "$FED" ] && ! dnf -q repoquery libc-client-devel 2>/dev/null | grep -q .; then
    # build-env (documented): Fedora >= 45 no longer ships the UW IMAP c-client library: built without the imap
    # extension (no php$V-php-imap package; PHP >= 8.4 has no imap extension at all)
    sed -i -E 's/^%global with_imap +1$/%global with_imap 0/' $S; grep -qE '^%bcond_without +imap' $S && echo '%_without_imap 1' > /etc/rpm/macros.zz-cldn-noimap
    grep -nE '^%global with_imap|^%bcond.*imap' $S; cat /etc/rpm/macros.zz-cldn-noimap 2>/dev/null || true
    add_note "$CLDN_OSNAME build-env: no imap extension (Fedora no longer ships the c-client library)"
  fi
  if [ -n "$FED" ] && [ "$V" -lt 82 ] && dnf -q repoquery openssl3-devel 2>/dev/null | grep -q .; then
    # build-env (documented): Fedora >= 45 ships OpenSSL 4 (opaque ASN1_STRING, not supported by PHP < 8.2): built
    # against Fedora's own OpenSSL 3 compatibility package openssl3-devel (runtime: openssl3-libs, libssl.so.3)
    sed -i -E 's/^(BuildRequires: *)openssl-devel( *>= *[0-9.]+)?$/\1openssl3-devel/' $S; grep -nE '^BuildRequires: *(openssl|pkgconfig.openssl)' $S || true
    dnf -y -q install openssl3-devel; rpm -q openssl3-devel; ! rpm -q openssl-devel | grep -q "^openssl-devel-[0-9]"
    add_note "$CLDN_OSNAME build-env: built against Fedora's OpenSSL 3 compatibility package (openssl3-devel; Fedora ships OpenSSL 4)"
  fi
  if [ -n "$FED" ] && [ "$V" -lt 74 ]; then
    # build-env (documented): PHP < 7.4 needs the ICU 69 API (our rebuild of Remi's icu69, provides libicu-devel = 69.1);
    # installed first so that other build requirements (Fedora libxml2-devel requires libicu-devel) do not pull ICU 77
    dnf -y -q install libicu69-devel; rpm -q libicu69-devel; ! rpm -q libicu-devel | grep -v 69.1
  fi
  $BUILDDEP --define "scl php$V" --define "_scl_prefix /opt/remi" $EL7_8X_WITHOUT $S
  if [ -n "$FED" ] && [ "$V" -lt 70 ]; then
    # build-env (documented): PHP 5.6's configure.in breaks with Autoconf 2.72 (Fedora >= 40); in this throwaway build
    # container Autoconf 2.71 from AlmaLinux 10 (noarch, signature verified, build-only, never published) is used
    # (rpm >= 6, Fedora >= 45, rejects packages signed with an unknown key: AlmaLinux 10 key imported, signature checked)
    rpm --import /work/fedora-buildtools/RPM-GPG-KEY-AlmaLinux-10; rpm -K /work/fedora-buildtools/autoconf-2.71-*.el10.noarch.rpm | grep -q "signatures OK"
    rpm -Uvh --oldpackage /work/fedora-buildtools/autoconf-2.71-*.el10.noarch.rpm; autoconf --version | head -1 | grep -q " 2.71$"
    add_note "$CLDN_OSNAME build-env: built with Autoconf 2.71 (AlmaLinux 10 package, build container only; PHP 5.6 configure breaks with 2.72)"
  fi
  if [ -n "$FCXML" ]; then
    PR=/opt/remi/php$V/root/usr; echo "  fc: private libxml2 $($PR/bin/xml2-config --version), libxslt $($PR/bin/xslt-config --version)"
    [ "$($PR/bin/xml2-config --version)" = 2.9.7 ] && [ "$($PR/bin/xslt-config --version)" = 1.1.32 ]
  fi
  # after builddep: installing openssl-devel (1.0.2) rewrites openssl.pc, so the OpenSSL 1.1.1 override comes last
  if [ "$EL" = 7 ] && [ "$V" -ge 82 ]; then . /work/el7-openssl11-pc.sh; fi
  if { [ "$EL" = 7 ] && [ "$V" -ge 84 ]; } || { [ "$EL" = 6 ] && [ "$V" -ge 74 ]; }; then
    if [ "$EL" = 6 ]; then . /work/el6-privlibs-pc.sh; else . /work/el7-privlibs-pc.sh; fi
    # not every extension uses pkg-config flags (ext/pgsql takes none; pdo_pgsql was pointed at /usr): put the
    # private headers and libraries first for every compile/link, with the RPATH (%%configure keeps a preset LDFLAGS)
    PR=/opt/remi/php$V/root/usr
    sed -i 's#--with-pdo-pgsql=shared,%{_root_prefix}#--with-pdo-pgsql=shared#' $S; ! grep -q 'with-pdo-pgsql=shared,' $S
    # (EL6: also the private OpenSSL headers, ahead of EL6's own 1.0.1e in /usr/include)
    # (EL6 glibc 2.12: clock_gettime() is in librt; PHP >= 8.4 uses it for its high-resolution timer)
    if [ "$EL" = 6 ]; then export LIBS="-lrt${LIBS:+ $LIBS}"; fi
    if [ "$EL" = 6 ]; then export CPPFLAGS="-I$PR/include -I$PR/include/pgsql${CPPFLAGS:+ $CPPFLAGS}"; else export CPPFLAGS="-I$PR/include/pgsql${CPPFLAGS:+ $CPPFLAGS}"; fi
    # (the private static zlib/SQLite/libffi must stay symbol-isolated in each module: PHP's configure drops the
    # --exclude-libs of their .pc files, so it is given here; otherwise pdo_sqlite.so and sqlite3.so both export
    # their own SQLite copy and bind to each other's at run time)
    export LDFLAGS="-Wl,-z,relro -L$PR/lib64 -Wl,-rpath,$PR/lib64 -Wl,--exclude-libs,libsqlite3.a -Wl,--exclude-libs,libz.a -Wl,--exclude-libs,libffi.a -Wl,--exclude-libs,libgmp.a -Wl,--exclude-libs,libsodium.a"
    echo "  el7: CPPFLAGS=$CPPFLAGS LDFLAGS=$LDFLAGS"
  fi
  # build-env (documented): on EL7 Remi's newest patches meet EL7-only patch context; allow fuzz 1 there and
  # record every hunk that needed it (reviewed before publishing)
  FUZZ=0; [ "$EL" -le 7 ] && FUZZ=1
  # build-env (documented): EL7 GCC 4.8 is C++98 by default and ICU 73 headers need C++11 -> devtoolset-11 GCC
  # for PHP >= 7.4 (the binaries only need EL7's own runtime libraries)
  if [ "$EL" = 6 ]; then
    # (EL6: GCC 4.4 has no C++11 at all and the rebuilt ICU 69 headers need it -> devtoolset-9, the newest for EL6,
    # for every PHP version; its libstdc++ additions are linked statically)
    yum -y -q install devtoolset-9-gcc devtoolset-9-gcc-c++
    set +x; . /opt/rh/devtoolset-9/enable; set -x; gcc --version | head -1
  elif [ "$EL" -le 7 ] && [ "$V" -ge 74 ]; then
    yum -y -q install devtoolset-11-gcc devtoolset-11-gcc-c++
    set +x; . /opt/rh/devtoolset-11/enable; set -x; gcc --version | head -1
  fi
  # (--noclean: rpm >= 4.20, EL10, otherwise deletes the build tree, which holds the proof that our patches applied)
  NOCLEAN=""; rpmbuild --help 2>&1 | grep -q -- --noclean && NOCLEAN=--noclean
  # (rpm 4.8, EL6, has no --nocheck: end %check at once instead)
  NOCHECK="--nocheck"; rpmbuild --help 2>&1 | grep -q -- --nocheck || NOCHECK="--define=__spec_check_pre exit 0"
  rpmbuild -ba $NOCLEAN --define "scl php$V" --define "_scl_prefix /opt/remi" --define "_without_tests 1" --define "_default_patch_fuzz $FUZZ" $EL7_8X_WITHOUT "$NOCHECK" $S 2>&1 | tee /tmp/rpmbuild.log
  [ "${PIPESTATUS[0]}" = 0 ]
  grep -B3 "with fuzz" /tmp/rpmbuild.log | grep -E "^Patch #|^patching file|with fuzz" > $O/fuzz.txt || true
  # proof that our patches were really applied (patch -b leaves .cldnbailout / .cldnossl3 backups): never ship without
  cp /tmp/rpmbuild.log $O/rpmbuild.log
  if [ "$ADDPATCH" = 1 ]; then find ~/rpmbuild/BUILD -name '*.cldnbailout' | grep -c . | sed 's/^/  applied php2shell files: /'; find ~/rpmbuild/BUILD -name '*.cldnbailout' | grep -q .; fi
  if [ -n "$CLDN_OSSL3" ]; then find ~/rpmbuild/BUILD -name '*.cldnossl3' | grep -c . | sed 's/^/  applied openssl3 files: /'; find ~/rpmbuild/BUILD -name '*.cldnossl3' | grep -q .; fi
  rpm -qlp ~/rpmbuild/RPMS/x86_64/php$V-php-cli-*.rpm | grep -q "^/opt/remi/php$V/root/usr/bin/php$"
  cp ~/rpmbuild/RPMS/*/*.rpm ~/rpmbuild/SRPMS/*.rpm $O/
) > $O/build.log 2>&1
echo $? > $O/build.exit
