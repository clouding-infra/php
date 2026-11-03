# php-pecl-openswoole (4.x): include/swoole_proxy.h uses uint8_t without including <cstdint>, which GCC 14/15's C++ headers
# (EL >= 10, Fedora) no longer pull in indirectly: C++ is compiled with <cstdint> included first (CXXFLAGS only: the
# same flag in optflags would also reach the assembler sources), build only
if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 10 ]; }; then
  sed -i '0,/^%build/s//%build\nexport CXXFLAGS="%{optflags} -include cstdint"/' $S; grep -n -A1 '^%build' $S
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: C++ compiled with -include cstdint (swoole_proxy.h uses uint8_t without including it; GCC 14/15)"; fi

. /work/pecl/rpm/tweaks/openswoole-pgsql.inc
