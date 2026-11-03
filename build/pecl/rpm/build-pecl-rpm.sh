#!/bin/bash
# Inside almalinux:<el> / fedora:<n>: rebuild one of Remi's php-pecl-<ext> source RPMs for one of our PHP collections
# (phpXY). Changes: Release "<n>" -> "<n>.1%{?dist}.cldnN", a %changelog entry, and the documented build-environment
# changes of /work/pecl/rpm/tweaks/<srpm name>.sh. usage: [PECL_SRPM_DIR=<dir>] build-pecl-rpm.sh <XY> <srpm in /work/pecl/srpms> [rpmbuild args]
# (RPM_BASE_ONLY=1: only prepare the release's build environment, for a base image (/etc/pecl-rpm-base-ready); with
# that marker present, the preparation is skipped)
V=$1; SRPM=${PECL_SRPM_DIR:-/work/pecl/srpms}/$2; shift 2; FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then OS=fc$FED; else OS=el$(rpm -E %rhel); fi
N=$(basename $SRPM .src.rpm); NAME=$(echo $N | sed -E 's/-[^-]+-[^-]+$//'); O=/work/pecl/out/$OS/php$V/$NAME; rm -rf $O; mkdir -p $O
# (gRPC: ~15 GB of build tree and hours per collection: only in the heavy queue (RPM_HEAVY=1), one at a time)
case $NAME in php-pecl-grpc*) if [ -z "$RPM_HEAVY" ]; then echo HEAVY > $O/build.exit; exit 0; fi;; esac
(
  set -ex
  EL=$(rpm -E %rhel); [ -n "$FED" ] && EL=""
  PM=dnf; { [ "$EL" = 6 ] || [ "$EL" = 7 ]; } && PM=yum
  if [ -f /etc/pecl-rpm-base-ready ]; then :
  elif [ -n "$FED" ]; then PM=dnf; dnf -y -q install dnf-plugins-core rpm-build scl-utils-build createrepo_c python3; dnf -y -q install https://rpms.remirepo.net/fedora/remi-release-$FED.rpm; dnf config-manager setopt remi.enabled=1 2>/dev/null || dnf config-manager --set-enabled remi
  elif [ "$EL" -ge 8 ]; then PM=dnf; dnf -y -q install dnf-plugins-core rpm-build scl-utils-build epel-release createrepo_c python3; dnf -y -q install https://rpms.remirepo.net/enterprise/remi-release-$EL.rpm; dnf config-manager --set-enabled remi-safe remi; dnf config-manager --set-enabled powertools 2>/dev/null || dnf config-manager --set-enabled crb
  elif [ "$EL" = 6 ]; then PM=yum   # (EOL, Remi removed EL6: archived repositories + our rebuilt dependencies, as for its PHP builds)
    . /work/el6-repos.sh; yum -y -q install rpm-build scl-utils-build yum-utils createrepo python devtoolset-9-gcc devtoolset-9-gcc-c++
    # build-env (documented, build container only): EL6's Autoconf 2.63 is too old for phpize (>= 2.68): our EL6
    # build-only rebuilds of EL7's m4 / autoconf 2.69 / automake, as for EL6's PHP builds (never published)
    mkdir -p /btools; cp /work/rpm/out/el6/buildtools/*/*.rpm /btools/; rm -f /btools/*.src.rpm /btools/*-debuginfo-*; createrepo -q /btools
    printf '[cldnbtools]
name=clouding.io EL6 build-only tools
baseurl=file:///btools
gpgcheck=0
' > /etc/yum.repos.d/cldnbtools.repo
    yum -y -q install m4 autoconf automake libtool; yum -y -q update m4 autoconf automake patch; autoconf --version | head -1
    # build-env (documented): rpm 4.8 lacks these newer standard macros; same definitions as in later rpm releases (as for EL6's PHP builds)
    printf '%%license %%doc\n%%make_build %%{__make} %%{?_smp_mflags}\n%%make_install %%{__make} install DESTDIR=%%{?buildroot} INSTALL="install -p"\n' > /etc/rpm/macros.zz-cldn-el6
  else PM=yum; VAULT=https://archive.kernel.org/centos-vault/7.9.2009   # (EL7, EOL: archived base/SCL/EPEL, as for its PHP builds)
    sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/\$releasever|baseurl=$VAULT|" /etc/yum.repos.d/CentOS-*.repo
    rm -f /etc/yum.repos.d/CentOS-Sources.repo /etc/yum.repos.d/CentOS-Vault.repo /etc/yum.repos.d/CentOS-Media.repo
    yum -y -q install epel-release yum-utils centos-release-scl
    sed -i -e 's|^metalink=|#metalink=|' -e 's|^#baseurl=http://download.fedoraproject.org/pub/epel|baseurl=https://archives.fedoraproject.org/pub/archive/epel|' /etc/yum.repos.d/epel*.repo
    sed -i -e 's|^mirrorlist=|#mirrorlist=|' -e "s|^#\s*baseurl=http://mirror.centos.org/centos/7|baseurl=$VAULT|" /etc/yum.repos.d/CentOS-SCLo*.repo
    sed -i -e "s|http://vault.centos.org/centos/7|$VAULT|g" /etc/yum.repos.d/*.repo
    rpm -q remi-release >/dev/null 2>&1 || yum -y -q install https://rpms.remirepo.net/enterprise/remi-release-7.rpm; yum-config-manager -q --enable remi-safe remi >/dev/null
    yum -y -q install rpm-build scl-utils-build createrepo python3 devtoolset-11-gcc devtoolset-11-gcc-c++
  fi
  # (the interpreter is chosen after the packages above are installed: Fedora images have no Python)
  PY=$(command -v python3 || command -v python || echo /usr/libexec/platform-python)
  if [ -n "$RPM_BASE_ONLY" ]; then touch /etc/pecl-rpm-base-ready; exit 0; fi
  # build-env (documented), EL >= 8 and Fedora: the build dependencies come from what our users have (the distribution,
  # EPEL, php-repos.clouding.io for this release, our local outputs), not from Remi's live repositories: those carry
  # newer libraries than our published mirror of Remi (an extension built on them could not be installed by our users)
  if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 8 ]; }; then
    # (removed, not only disabled: on Fedora dnf5 keeps them enabled through its repos.override.d settings; an override
    # cannot enable a repository that is no longer defined) - and checked
    rm -f /etc/yum.repos.d/remi*.repo; ! $PM repolist 2>/dev/null | grep -qi '^remi'
    case $OS in fc*) RP=fedora/${OS#fc};; *) RP=el/${OS#el};; esac
    printf '[php-repos]\nname=php-repos.clouding.io\nbaseurl=https://php-repos.clouding.io/%s/x86_64/\ngpgcheck=0\npriority=10\n' $RP > /etc/yum.repos.d/php-repos.repo
    CLDN_ENVNOTE="- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)"
  fi
  if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then . /work/pecl/rpm/el6-forge.inc; fi
  rm -rf ~/rpmbuild /cldnlocal
  # local repository: our php$V build, its PECL/PEAR packages, our rebuilt dependencies, our private libraries
  mkdir -p /cldnlocal; for d in /work/rpm/out/$OS/php$V /work/rpm/out/$OS/php$V-pecl/* /work/rpm/out/$OS/deps/* /work/pecl/out/$OS/privlibs /work/pecl/out/$OS/php$V/*; do cp $d/*.rpm /cldnlocal/ 2>/dev/null || true; done
  rm -f /cldnlocal/*-debuginfo-* /cldnlocal/*-debugsource-* /cldnlocal/*.src.rpm; (createrepo_c -q /cldnlocal 2>/dev/null || createrepo -q /cldnlocal); printf '[cldnlocal]\nname=local php%s\nbaseurl=file:///cldnlocal\ngpgcheck=0\npriority=1\n' $V > /etc/yum.repos.d/cldnlocal.repo
  $PM -y -q install php$V-build php$V-runtime php$V-php-devel || {
    # (EL6 PHP >= 8.1: our php$V-php-devel asks for openssl-devel >= 1.0.2, which EL6 does not have; the extension needs
    # only the PHP headers: in this throwaway build container the -devel package is installed without that dependency)
    $PM -y -q install php$V-build php$V-runtime php$V-php-common php$V-php-cli; rpm -i --nodeps --nosignature /cldnlocal/php$V-php-devel-[0-9]*.rpm; }
  # (EL6/EL7: rpm < 4.12 refuses source RPMs that need rpmlib(RichDependencies): spec and sources are taken out with
  # rpm2cpio instead, and the "(a or b)" rich dependencies of the spec reduced to their first alternative)
  rpm -i --nosignature $SRPM || { mkdir -p ~/rpmbuild/SPECS ~/rpmbuild/SOURCES; (cd ~/rpmbuild/SOURCES && rpm2cpio $SRPM | cpio -idm --quiet && mv *.spec ../SPECS/); }
  S=$(ls ~/rpmbuild/SPECS/*.spec)
  if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then sed -i -E '/^(Build)?Requires:/s/\(([^ ()]+)( *[<>=]+ *[^ ()]+)? +(or|if|with) [^)]*\)/\1\2/g' $S; fi
  CLDN_NOTE="$CLDN_ENVNOTE"; T=/work/pecl/rpm/tweaks/$NAME.sh; [ -f $T ] && . $T
  # build-env (documented): rpm 4.8 (EL6) has no %license file attribute: the license files are listed with %doc
  if [ "$EL" = 6 ]; then sed -i 's/^%license /%doc /' $S; ! grep -q '^%license' $S
    CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL6 build-env: license files listed with %doc (rpm 4.8 has no %license)"; fi
  # build-env (documented): PHP < 7.4's phpize macros use $SED before Fedora's libtool sets it (the extension's include
  # flags were silently lost): SED preset for configure, as for our Fedora PHP 5.6 PECL builds
  if [ -n "$FED" ] && [ "$V" -lt 74 ]; then export SED=/usr/bin/sed; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- Fedora $FED build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use \$SED before libtool sets it)"; fi
  # build-env (documented), Fedora >= 43: rpm >= 4.20 rejects the old "%patchN" form (same meaning: "%patch -P N"), and
  # GCC 15 defaults to C23 and makes incompatible pointer types an error: C is compiled as gnu17 with a warning, as
  # with the GCC these Remi specs were written for
  OPTX=""
  if [ -n "$FED" ] && [ "$FED" -ge 43 ]; then sed -i -E 's/^%patch([0-9]+)/%patch -P \1/' $S
    OPTX="-std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=implicit-int"; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- Fedora $FED build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with $OPTX (GCC 15 defaults to C23)"; fi
  # (EL >= 10: GCC 14 also makes incompatible pointer types an error: a warning, as with the GCC of these Remi specs)
  # (both, GCC >= 14: implicit int too: phpize's PHP_CHECK_FUNC_LIB confirms a function found in a library with the
  # run test "main() { return (0); }", which no longer compiled: the function was reported missing, e.g. rrd's
  # rrd_graph_v (configure error) or gmagick's omp_pause_resource_all (silently left out))
  if [ -n "$EL" ] && [ "$EL" -ge 10 ]; then OPTX="-Wno-error=incompatible-pointer-types -Wno-error=implicit-int"; CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env: C compiled with $OPTX (GCC 14)"; fi
  # build-env (documented), EL6/EL7 (rpm 4.8/4.11): no weak dependencies (Recommends/Suggests/Supplements/Enhances
  # lines removed; they are only hints) and libpq's development package is called postgresql-devel there
  if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then sed -i -E '/^(Recommends|Suggests|Supplements|Enhances):/d; s/^(BuildRequires:.*[[:space:],])libpq-devel/\1postgresql-devel/' $S
    CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- EL$EL build-env (rpm $(rpm --version | awk '{print $3}')): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config"; fi
  if [ "$EL" = 6 ] || [ "$EL" = 7 ]; then . /work/pecl/rpm/el67-libs.inc; fi
  # (our private libraries php-cldn-<lib> on the other releases too, where they lack a library: e.g. libgearman on EL10 / Fedora)
  if [ "$EL" != 6 ] && [ "$EL" != 7 ]; then PCX=""; . /work/pecl/rpm/privlibs-hook.inc; [ -z "$PCX" ] || export PKG_CONFIG_PATH="$PCX${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"; fi
  # build-env (documented), EL >= 8 / Fedora: Remi's own library packages librdkafka1php, remi-librdkafka and
  # remi-libmemcached-awesome (also written %{?vendeur:%{vendeur}-}<lib>, under /opt/<vendeur>/<lib>) are only in Remi's
  # repositories: the distribution's librdkafka (EL9 1.6, EL10 2.1, Fedora 2.x) and libmemcached-awesome (EL9 CRB, EL10,
  # Fedora) are used instead
  if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 8 ]; }; then
    for x in librdkafka libmemcached-awesome; do
      grep -qE "(librdkafka1php|remi-$x|vendeur\}-\}$x|/opt/%\{\?vendeur:%\{vendeur\}/\}$x)" $S || continue
      $PM -q list available $x-devel >/dev/null 2>&1 || continue
      sed -i -E "s#%\{\?vendeur:%\{vendeur\}-\}$x#remi-$x#g; s#/opt/%\{\?vendeur:%\{vendeur\}/\}$x#/opt/remi/$x#g; s#/opt/%\{vendeur\}/$x#/opt/remi/$x#g" $S
      [ $x = librdkafka ] && sed -i -E 's/librdkafka1php/remi-librdkafka/g' $S
      # (the run-time Requires becomes the distribution's package, without Remi's minimum version: Remi's specs filter the
      # automatic soname requirement on the /opt copy, so this line is the only dependency on the library)
      sed -i -E "/^BuildRequires:/s/remi-$x-devel/$x-devel/g; s/^(Requires:[[:space:]]+)remi-$x(%\{\?_isa\})?([[:space:]].*)?\$/\1$x\2/; s#/opt/remi/$x#/usr#g" $S
      grep -nE "$x" $S | grep -iE 'Requires|/usr' | head -4
      CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: $x of the distribution (Remi's own $x package is not in our repository)"; done; fi
  # build-env (documented), Fedora / EL >= 10: older specs ask for postgresql-devel, which there resolves to the server's
  # postgresql-private-devel (no pg_config); libpq's development package is libpq-devel, as in Remi's current specs
  if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 10 ]; }; then
    if grep -qE '^BuildRequires:.*postgresql-devel' $S; then sed -i -E 's/^(BuildRequires:.*)postgresql-devel/\1libpq-devel/' $S
      CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)"; fi; fi
  CLDN_NOTE="$CLDN_NOTE" $PY /work/pecl/rpm/spec-release.py $S
  if [ "$PM" = dnf ]; then dnf -y builddep --define "scl php$V" --define "_scl_prefix /opt/remi" --define "vendeur remi" --define "_without_tests 1" "$@" $S
  else  # (yum-builddep has no --define: evaluate the spec into a source RPM with the same defines, then builddep that)
    SR=$(rpmbuild -bs --nodeps --define "scl php$V" --define "_scl_prefix /opt/remi" --define "vendeur remi" --define "_without_tests 1" "$@" $S | sed -n 's/^Wrote: //p' | tail -1); yum-builddep -y $SR
  fi
  # (the pkg-config files of el67-libs.inc (EL6 krb5, EL7 OpenSSL 1.1), made now that their -devel packages are installed)
  for m in /tmp/cldn-pc/mk-*.sh; do [ -x "$m" ] && $m; done; head -3 /tmp/cldn-pc/*.pc 2>/dev/null || true
  # (all builds: _without_tests, the macro of --without tests, which dnf builddep does not take (Remi specs: no test-only BuildRequires such as a redis server; %check is not run))
  # build-env (documented): the same devtoolset GCC as this release's PHP builds (EL6: devtoolset-9, EL7: devtoolset-11)
  if [ "$EL" = 6 ]; then set +x; . /opt/rh/devtoolset-9/enable; set -x; elif [ "$EL" = 7 ] && [ -z "$FED" ]; then set +x; . /opt/rh/devtoolset-11/enable; set -x; fi
  # (rpm 4.8, EL6, has no --nocheck: end %check at once instead, as in the EL6 PHP builds)
  NOCHECK="--nocheck"; rpmbuild --help 2>&1 | grep -q -- --nocheck || NOCHECK="--define=__spec_check_pre exit 0"
  # (plus the compiler flags a tweaks/<name>.sh asks for: $CLDN_OPTX)
  OPTX="$OPTX${CLDN_OPTX:+ $CLDN_OPTX}"; OPTD=(); [ -n "$OPTX" ] && OPTD=(--define "optflags $(rpm -E %optflags) $OPTX")
  rpmbuild -ba --define "scl php$V" --define "_scl_prefix /opt/remi" --define "vendeur remi" --define "_without_tests 1" "${OPTD[@]}" "$NOCHECK" "$@" $S
  cp ~/rpmbuild/RPMS/*/*.rpm ~/rpmbuild/SRPMS/*.rpm $O/
  for r in $O/*.x86_64.rpm; do echo "== $(basename $r)"; rpm -qp --requires $r | grep -iE 'magick|cldn' || true; done
) > $O/build.log 2>&1
echo $? > $O/build.exit
