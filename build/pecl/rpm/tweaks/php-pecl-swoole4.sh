# php-pecl-swoole4 (4.x): include/swoole_proxy.h uses uint8_t without including <cstdint>, which GCC 14/15's C++ headers
# (EL >= 10, Fedora) no longer pull in indirectly: C++ is compiled with <cstdint> included first (CXXFLAGS only: the
# same flag in optflags would also reach the assembler sources), build only
if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 10 ]; }; then
  sed -i '0,/^%build/s//%build\nexport CXXFLAGS="%{optflags} -include cstdint"/' $S; grep -n -A1 '^%build' $S
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: C++ compiled with -include cstdint (swoole_proxy.h uses uint8_t without including it; GCC 14/15)"; fi
# (swoole 4.3: two Python 2 example scripts (examples/process/echo.py, tests/swoole_process/echo.py) are installed as
# documentation and tests; the build-time byte-compilation with Python 3 fails on them: a byte-compile error there is
# not fatal (the scripts are installed unchanged, without .pyc), as for documentation; defined on the first line, before
# %scl_package expands the install post-processing)
if [ -n "$FED" ] || { [ -n "$EL" ] && [ "$EL" -ge 9 ]; }; then
  sed -i '1i %global _python_bytecompile_errors_terminate_build 0' $S; grep -n '_python_bytecompile_errors_terminate_build' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: Python byte-compile errors not fatal (two Python 2 example scripts installed as documentation)"; fi
# (swoole 4.x, Fedora >= 45: OpenSSL 4 removed SSLv3_method() & co. without defining OPENSSL_NO_SSL3_METHOD, the guard
# src/protocol/ssl.c uses: our fix extends the guard to OPENSSL_VERSION_MAJOR < 4, so SSLv3 stays unavailable there)
if [ -n "$FED" ] && [ "$FED" -ge 45 ]; then
  sed -i '/^%build/a find . -path "*src/protocol/ssl.c" -exec sed -i "s/^#ifndef OPENSSL_NO_SSL3_METHOD$/#if !(defined(OPENSSL_NO_SSL3_METHOD) || OPENSSL_VERSION_MAJOR >= 4)/" {} +' $S
  grep -n 'OPENSSL_VERSION_MAJOR' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- our fix: src/protocol/ssl.c SSLv3 guard extended to OpenSSL < 4 (OpenSSL 4 removed the SSLv3 methods)"; fi
