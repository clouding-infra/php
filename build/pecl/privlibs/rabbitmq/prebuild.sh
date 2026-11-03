# Sourced by build-privlib.sh before the build (build container only).
PRENOTE=""
# (soname majors of the libraries, for the shlibs file)
SOMAJOR=4
SOMAJOR_librabbitmq=4
# Debian 7 wheezy: CMake 2.8.9 is too old (>= 2.8.12): our build-only CMake 3.25 (pecl/buildtools/build-wheezy-toolchain.sh)
if [ "$C" = wheezy ]; then tar xzf /work/pecl/out/wheezy/tools/cldn-toolchain.tar.gz -C /; export PATH=/opt/cldn-toolchain/bin:$PATH; cmake --version | head -1
  PRENOTE=" Debian 7 wheezy: configured with our build-only CMake 3.25 (wheezy's CMake 2.8.9 is too old)."; fi
