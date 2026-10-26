#!/bin/bash
# Inside centos:6: build remi-libzip 1.11.4 for EL6 (el6-remi-libzip.spec). CMake >= 3.10 does not exist for EL6:
# a build-only CMake 3.17.5 is bootstrapped here from EPEL7's cmake3-3.17.5-1.el7 source tarball (never packaged).
O=/work/out/el6/deps/remi-libzip-1.11.4; rm -rf $O; mkdir -p $O
(
  set -ex
  . /work/el6-repos.sh
  yum -y -q install rpm-build gcc gcc-c++ make tar xz bzip2 zlib-devel bzip2-devel openssl-devel xz-devel libzstd-devel devtoolset-9-gcc-c++
  # build-only CMake (C++11 -> devtoolset-9), bundled third-party libs, installed outside the RPM
  mkdir -p /tmp/cm && cd /tmp/cm && rpm2cpio /work/srpms/cmake3-3.17.5-1.el7.src.rpm | cpio -id --quiet '*CMake-3.17.5.tar.gz' && tar -xzf CMake-3.17.5.tar.gz
  cd $(ls -d /tmp/cm/*/ | head -1); set +x; . /opt/rh/devtoolset-9/enable; set -x
  ./bootstrap --prefix=/opt/cmake-buildtool --parallel=$(nproc) -- -DCMAKE_USE_OPENSSL=OFF > /tmp/cmake-bootstrap.log 2>&1 || { tail -20 /tmp/cmake-bootstrap.log; exit 1; }
  make -j$(nproc) > /tmp/cmake-make.log 2>&1 && make install > /dev/null; /opt/cmake-buildtool/bin/cmake --version | head -1
  # libzip itself also with devtoolset-9's GCC 9 (still enabled): EL6's GCC 4.4 lacks deprecated("message") attributes
  gcc --version | head -1
  mkdir -p ~/rpmbuild/SOURCES ~/rpmbuild/SPECS; cd ~/rpmbuild/SOURCES && rpm2cpio /work/srpms/libzip-1.11.4-3.fc44.src.rpm | cpio -id --quiet '*libzip-1.11.4.tar.xz'
  cp /work/el6-remi-libzip.spec ~/rpmbuild/SPECS/
  CMAKE=/opt/cmake-buildtool/bin/cmake rpmbuild -ba --define "dist .el6" ~/rpmbuild/SPECS/el6-remi-libzip.spec
  cp ~/rpmbuild/RPMS/*/*.rpm ~/rpmbuild/SRPMS/*.rpm $O/
  rpm -qlp $O/remi-libzip-1.11.4-*.x86_64.rpm | grep -q '/opt/remi/libzip/lib64/libzip.so.5$'
) > $O/build.log 2>&1
echo $? > $O/build.exit
