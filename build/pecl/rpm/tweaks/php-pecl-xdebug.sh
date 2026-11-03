# php-pecl-xdebug 2.x: the debugclient's buildconf looks for libtool with "which", which the minimal EL >= 9 / Fedora
# build containers do not have ("libtool not found"): which added to the build dependencies
if grep -q 'buildconf' $S && ! grep -qE '^BuildRequires:.*[[:space:]]which([[:space:]]|$)' $S; then
  sed -i -E '0,/^BuildRequires:/s//BuildRequires:  which\n&/' $S; grep -n '^BuildRequires:  which' $S | head -1
  CLDN_NOTE="${CLDN_NOTE:+$CLDN_NOTE
}- build-env: which added to the build dependencies (debugclient's buildconf uses it to find libtool)"; fi
