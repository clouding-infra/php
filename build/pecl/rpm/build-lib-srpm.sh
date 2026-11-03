#!/bin/bash
# Inside a pecl-rpm-base:<release> image: rebuild one of Remi's private library source RPMs (remi-libssh2,
# remi-librdkafka..., installed under /opt/remi/<lib>, their sonames neither provided nor required, so they never stand
# in for a system library) for this release, into /work/pecl/out/<release>/privlibs (used by the PECL builds).
# Changes: Release "<r>" -> "<r>.1%{?dist}.cldnN" and a %changelog entry (spec-release.py).
# usage: build-lib-srpm.sh <srpm in /work/pecl/rpm/remi/srpms>
SRPM=/work/pecl/rpm/remi/srpms/$1; FED=$(rpm -E '%{?fedora}'); if [ -n "$FED" ]; then OS=fc$FED; else OS=el$(rpm -E %rhel); fi
EL=$(rpm -E %rhel); [ -n "$FED" ] && EL=""; N=$(basename $SRPM .src.rpm); O=/work/pecl/out/$OS/privlibs; mkdir -p $O
rm -f $O/build-$N.exit
(
  set -ex
  PM=dnf; { [ "$EL" = 6 ] || [ "$EL" = 7 ]; } && PM=yum
  PY=$(command -v python3 || command -v python || echo /usr/libexec/platform-python)
  rm -rf ~/rpmbuild; rpm -i --nosignature $SRPM; S=$(ls ~/rpmbuild/SPECS/*.spec)
  N2="- private library for the PHP extension packages of php-repos.clouding.io (Remi's packaging, unchanged)"
  if [ "$EL" = 6 ]; then . /work/pecl/rpm/el6-forge.inc
    # build-env (documented), EL6: OpenSSL 1.0.1 is too old (>= 1.0.2): a library that needs OpenSSL is built once per
    # PHP collection (CLDN_COLL=XY): package phpXY-<name> under /opt/remi/<lib>-phpXY, against the private OpenSSL 1.1
    # of that collection's PHP (phpXY-cldn-libs, found through the RPATH, required by the package), so an extension
    # uses the same OpenSSL as its PHP
    CC6=${CLDN_COLL:-85}
    if grep -qE '^BuildRequires:.*openssl-devel' $S; then
      [ -n "$CLDN_COLL" ] || { echo "EL6 library with OpenSSL: CLDN_COLL=<collection> needed"; exit 3; }
      sed -i -E 's/^(BuildRequires:.*)openssl-devel( *[<>=]+ *[0-9:.]+)?/\1php'$CC6'-cldn-libs-devel/' $S
      sed -i -E 's/^(Name:[[:space:]]*)%\{vendeur\}-%\{projname\}/\1php'$CC6'-%{vendeur}-%{projname}/; s#^(%global _prefix /opt/%\{vendeur\}/%\{projname\})$#\1-php'$CC6'#' $S
      # (Remi's other spelling, e.g. librdkafka, libmemcached-awesome: %{?vendeur:%{vendeur}-}%{libname|projname})
      sed -i -E 's/^(Name:[[:space:]]*)(%\{\?vendeur:%\{vendeur\}-\}%\{(projname|libname)\})/\1php'$CC6'-\2/; s#^(%global _prefix /opt/%\{\?vendeur:%\{vendeur\}/\}%\{(projname|libname)\})$#\1-php'$CC6'#' $S
      grep -E '^Name:|^%global _prefix' $S
      sed -i '0,/^Release:/s//Requires: php'$CC6'-cldn-libs\nRelease:/' $S
      D=/opt/remi/php$CC6/root/usr; export PKG_CONFIG_PATH=$D/lib64/pkgconfig CPPFLAGS="-I$D/include" LDFLAGS="-L$D/lib64 -Wl,-rpath,$D/lib64"
      N2="$N2
- EL6 build-env: one build per PHP collection (php$CC6-...), OpenSSL from php$CC6-cldn-libs (private OpenSSL 1.1 of that EL6 PHP collection), through the RPATH"; fi
    # build-env (documented), EL6 rpm 4.8: explicit %defattr in every %files section (implied by later rpm releases),
    # and SASL by package name (EL6's cyrus-sasl ships no libsasl2.pc)
    sed -i -E '/^%files/{n;/^%defattr/!s/^/%defattr(-,root,root,-)\n/}' $S
    sed -i -E 's/pkgconfig\(libsasl2\)/cyrus-sasl-devel/' $S
    # (rpm 4.8 cannot archive %ghost directory entries: they only mark directory ownership, and are removed)
    sed -i -E '/^%ghost /d; /^%\{\?_licensedir:%ghost /d' $S
    # (rpm 4.8 has no %license file attribute: the license files are listed with %doc, as for our EL6 PECL builds)
    sed -i 's/^%license /%doc /' $S
    # (CMake >= 3.x: our build-only CMake 3.25 for EL6, rpm/build-el6-cmake.sh; its %cmake macros are the ones of EL6's cmake)
    if grep -qE '^BuildRequires:.*cmake' $S; then tar xzf /work/pecl/out/el6/tools/cldn-cmake.tar.gz -C /; export PATH=/opt/cldn-cmake/bin:$PATH; echo '%__cmake /opt/cldn-cmake/bin/cmake' > /etc/rpm/macros.zz-cldn-cmake
      sed -i -E 's/^(BuildRequires:.*)cmake3?( *[<>=]+ *[0-9.]+)?/\1cmake/' $S; cmake --version | head -1
      N2="$N2
- EL6 build-env: configured with our build-only CMake 3.25 (EL6's CMake is too old)"; fi
    N2="$N2
- EL6 build-env (rpm 4.8): %defattr in the %files sections; SASL BuildRequires by package name"
  fi
  # (per-library build-environment changes: /work/pecl/rpm/lib-tweaks/<srpm name>.sh)
  T=/work/pecl/rpm/lib-tweaks/$(rpm -qp --qf "%{name}" $SRPM 2>/dev/null).sh; if [ -f $T ]; then . $T; fi
  CLDN_NOTE="$N2" $PY /work/pecl/rpm/spec-release.py $S
  # (the PHP collection packages, e.g. php85-cldn-libs-devel, from our EL6 builds)
  mkdir -p /cldnlocal; for d in /work/rpm/out/$OS/php${CC6:-85} /work/rpm/out/$OS/deps/*; do cp $d/*.rpm /cldnlocal/ 2>/dev/null || true; done
  rm -f /cldnlocal/*debug* /cldnlocal/*.src.rpm; (createrepo_c -q /cldnlocal 2>/dev/null || createrepo -q /cldnlocal); printf '[cldnlocal]\nname=local\nbaseurl=file:///cldnlocal\ngpgcheck=0\n' > /etc/yum.repos.d/cldnlocal.repo
  if [ "$PM" = dnf ]; then dnf -y builddep --define "vendeur remi" $S
  else SR=$(rpmbuild -bs --nodeps --define "vendeur remi" $S | sed -n 's/^Wrote: //p' | tail -1); yum-builddep -y $SR; fi
  # (the same devtoolset GCC as this release's PHP builds)
  if [ "$EL" = 6 ]; then set +x; . /opt/rh/devtoolset-9/enable; set -x; elif [ "$EL" = 7 ]; then set +x; . /opt/rh/devtoolset-11/enable; set -x; fi
  NOCHECK="--nocheck"; rpmbuild --help 2>&1 | grep -q -- --nocheck || NOCHECK="--define=__spec_check_pre exit 0"
  # (EL6, rpm 4.8: the data/man directories follow the spec's own %_prefix, as in later rpm releases)
  # (and no debuginfo subpackage on EL6: rpm 4.8 cannot archive it for these /opt-prefixed specs)
  XD=(); [ "$EL" = 6 ] && XD=(--define '_datadir %{_prefix}/share' --define '_mandir %{_prefix}/share/man' --define '_docdir %{_prefix}/share/doc' --define 'debug_package %{nil}')
  rpmbuild -ba --define "vendeur remi" "${XD[@]}" "$NOCHECK" $S
  cp ~/rpmbuild/RPMS/*/*.rpm ~/rpmbuild/SRPMS/*.rpm $O/
  for r in ~/rpmbuild/RPMS/*/*.rpm; do echo "== $(basename $r)"; rpm -qpl $r | head -5; done
) > $O/build-$N.log 2>&1
echo $? > $O/build-$N.exit
