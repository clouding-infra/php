# php-grpc-5 (gRPC 1.33): gRPC core is C++17 and needs a newer GCC than wheezy (4.7), trusty/xenial (4.8/5.4), bionic (7.5) and focal
# (9.4, which hits an internal compiler error on it) have
case $C in wheezy|trusty|xenial) CLDN_GCC=9;; bionic|focal) CLDN_GCC=11;; esac
# build-env (documented): compiled without debug information (-g0): with it, the build tree of the bundled gRPC core
# for every PHP version takes more than 17 GB (the -dbgsym packages are therefore empty for this source)
export DEB_CFLAGS_APPEND="${DEB_CFLAGS_APPEND:+$DEB_CFLAGS_APPEND }-g0" DEB_CXXFLAGS_APPEND="${DEB_CXXFLAGS_APPEND:+$DEB_CXXFLAGS_APPEND }-g0"
TWEAKNOTE="$TWEAKNOTE Build-env: compiled without debug information (-g0; the gRPC core build tree is otherwise > 17 GB)."
