#!/bin/bash
# Inside a pecl-rpm-base:el6 image: build the build-only CMake of the EL6 private-library builds (never published, never
# installed outside a build container): CMake 3.25.3 (the same checksum-verified source as the Debian 7 toolchain),
# compiled with devtoolset-9, the C++ runtime linked statically. EL6's CMake 2.8 is too old for current libraries.
# usage: build-el6-cmake.sh   (output: /work/pecl/out/el6/tools/cldn-cmake.tar.gz, /opt/cldn-cmake)
O=/work/pecl/out/el6/tools; mkdir -p $O; P=/opt/cldn-cmake
(
  set -ex
  set +x; . /opt/rh/devtoolset-9/enable; set -x
  rm -rf /b && mkdir -p /b && cd /b; tar xzf /work/pecl/src-tools/cmake-3.25.3.tar.gz; cd cmake-3.25.3
  LDFLAGS="-static-libstdc++ -static-libgcc" ./bootstrap --prefix=$P --parallel=4 -- -DCMAKE_USE_OPENSSL=OFF -DBUILD_TESTING=OFF
  make -j4; make install
  $P/bin/cmake --version | head -1
  tar czf $O/cldn-cmake.tar.gz -C / ${P#/}; ls -la $O/cldn-cmake.tar.gz
) > $O/build-cmake.log 2>&1
echo $? > $O/build-cmake.exit
