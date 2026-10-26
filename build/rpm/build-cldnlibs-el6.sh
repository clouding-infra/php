#!/bin/bash
# Inside centos:6: build php<XY>-cldn-libs (cldn-libs-el6.spec) for one SCL. usage: build-cldnlibs-el6.sh <XY>
V=$1; O=/work/out/el6/cldnlibs/php$V; rm -rf $O; mkdir -p $O
(
  set -ex
  . /work/el6-repos.sh
  yum -y -q install rpm-build redhat-rpm-config tcl gcc make perl zlib-devel xz-devel krb5-devel devtoolset-9-gcc
  rpm -E '%{?filter_setup:filter_setup defined}'
  mkdir -p ~/rpmbuild/SOURCES ~/rpmbuild/SPECS; cp /work/el7-privlibs/*-patched.tar.gz ~/rpmbuild/SOURCES/; cp /work/cldn-libs-el6.spec ~/rpmbuild/SPECS/
  set +x; . /opt/rh/devtoolset-9/enable; set -x; gcc --version | head -1
  rpmbuild -ba --define "scl_php php$V" ~/rpmbuild/SPECS/cldn-libs-el6.spec
  cp ~/rpmbuild/RPMS/x86_64/php$V-cldn-libs-*.rpm ~/rpmbuild/SRPMS/php$V-cldn-libs-*.rpm $O/
  for r in $O/*.x86_64.rpm; do echo "== $r"; rpm -qp --provides $r; echo "-- requires"; rpm -qp --requires $r; done
  rpm -qlp $O/php$V-cldn-libs-1-*.x86_64.rpm
) > $O/build.log 2>&1
echo $? > $O/build.exit
