# Sourced by build-privlib.sh before the build (build container only).
PRENOTE=""
# (soname majors of the libraries, for the shlibs file)
SOMAJOR=8
SOMAJOR_libgearman=8
# Debian 7 wheezy: libgearman's C++ code needs a newer compiler than GCC 4.7: our build-only GCC 9.5
# (pecl/buildtools/build-wheezy-toolchain.sh); its C++ runtime is linked statically and not exported
if [ "$C" = wheezy ]; then tar xzf /work/pecl/out/wheezy/tools/cldn-toolchain.tar.gz -C /; export PATH=/opt/cldn-toolchain/bin:$PATH CC=/opt/cldn-toolchain/bin/gcc CXX=/opt/cldn-toolchain/bin/g++
  export DEB_LDFLAGS_APPEND="-static-libstdc++ -static-libgcc -Wl,--exclude-libs,ALL"
  # (as for the PECL builds: libtool links with explicit -lstdc++ -lgcc_s, so the toolchain's shared libstdc++ and
  # .la files are removed (its static -fPIC libstdc++.a is used) and libgcc_s is the system's libgcc_s.so.1)
  rm -f /opt/cldn-toolchain/lib64/libstdc++.so* /opt/cldn-toolchain/lib64/*.la /opt/cldn-toolchain/lib64/libgcc_s.so*; ln -s /lib/x86_64-linux-gnu/libgcc_s.so.1 /opt/cldn-toolchain/lib64/libgcc_s.so
  # (the old C++ ABI of GCC 4.7, so that the programs link with wheezy's Boost)
  export DEB_CXXFLAGS_APPEND="-D_GLIBCXX_USE_CXX11_ABI=0"
  PRENOTE=" Debian 7 wheezy: compiled with our build-only GCC 9.5 (GCC 4.7 cannot compile libgearman's C++), C++ runtime linked statically and not exported."; fi
