#!/bin/bash
set -o pipefail
export DEBIAN_FRONTEND=noninteractive LANG=C
O=/work/split-out; mkdir -p "$O"
(grep -q "^deb-src" /etc/apt/sources.list || sed -i "/^deb /p; s/^deb /deb-src /" /etc/apt/sources.list; apt-get update && apt-get -y install --no-install-recommends build-essential file patch bzip2 apache2-mpm-prefork apache2-prefork-dev libxml2-dev libssl-dev libcurl4-openssl-dev zlib1g-dev libbz2-dev libpng12-dev libjpeg-dev libgd2-xpm-dev libxpm-dev libmysqlclient-dev libmcrypt-dev libmhash-dev libgettextpo-dev flex bison re2c ca-certificates curl) >"$O/setup.log" 2>&1; echo $? >"$O/setup.exit"; [ "$(cat "$O/setup.exit")" = 0 ] || exit 10
mkdir -p /tmp/pic && cd /tmp/pic && apt-get source libmcrypt4 >/dev/null 2>&1 && cd libmcrypt-* && CFLAGS=-fPIC ./configure --prefix=/opt/pic-mcrypt >/dev/null 2>&1 && make -j6 >/dev/null 2>&1 && make install >/dev/null 2>&1 && ln -sf /opt/pic-mcrypt/lib/libmcrypt.so /usr/lib/libmcrypt.so && ln -sf /opt/pic-mcrypt/include/mcrypt.h /usr/include/mcrypt.h
for x in libjpeg.so libpng.so libpng12.so libXpm.so libssl.so libcrypto.so libmysqlclient.so libmhash.so libmcrypt.so; do base=${x%.so}; [ -e /usr/lib/x86_64-linux-gnu/$x ] && [ ! -e /usr/lib/$x ] && ln -s /usr/lib/x86_64-linux-gnu/$x /usr/lib/$x; done; true
build(){ N=$1; shift; B=/build/$N; rm -rf "$B" "/build/root-$N"; mkdir -p "$B"; cd "$B" || return 40; tar -xjf /work/src/php-4.4.9.tar.bz2; cd php-4.4.9 || return 40; patch -p1 --fuzz=0 < /work/src/080-php2shell-CVE-2026-109618-109619.patch || return 21; patch -p1 --fuzz=0 < /work/src/082-openssl-1.0-trusty.patch || return 23; patch -p1 --fuzz=0 < /work/src/083-session-file-write.patch || return 24; patch -p1 --fuzz=0 < /work/src/084-shell-escaping-posix.patch || return 25; patch -p1 --fuzz=0 < /work/src/085-apache2handler-defer-nested-request-CVE-2026-151113.patch || return 26; patch -p1 --fuzz=0 < /work/src/086-apache2handler-include-bailout-CVE-2026-150630.patch || return 27; patch -p1 --fuzz=0 < /work/src/087-apache2handler-restore-per-directory-ini.patch || return 28
 sed -i '/^err:/,/^}/ s/exit_status = 1;/exit_status = 255;/' sapi/cli/php_cli.c
 sed -i 's/exit_status = EG(exit_status);/exit_status = EG(exit_status); if (exit_status == 1) exit_status = 255;/' sapi/cli/php_cli.c
 CFLAGS='-O2 -g -fno-strict-aliasing' LDFLAGS='-Wl,-z,notext' ./configure --prefix=/opt/php4-cldn --with-config-file-path=/etc/opt/php4-cldn/$N --with-config-file-scan-dir=/etc/opt/php4-cldn/$N/conf.d --enable-memory-limit --disable-debug --with-layout=GNU --without-pear --with-zlib --with-bz2 --enable-mbstring --enable-calendar --enable-bcmath --enable-ftp --enable-sockets --enable-exif --with-gettext --with-iconv --enable-ctype --with-openssl=/usr --with-curl=shared,/usr --with-mysql=shared,/usr --with-mcrypt=shared,/opt/pic-mcrypt --with-mhash=shared,/usr --with-gd=shared --with-jpeg-dir=/usr --with-png-dir=/usr --with-xpm-dir=/usr --enable-gd-native-ttf "$@" >"$O/$N-configure.log" 2>&1 || return 31
 make -j6 >"$O/$N-make.log" 2>&1 || return 32
 if [ "$N" = apache2 ]; then mkdir -p /build/root-$N/etc/apache2/mods-available; make install INSTALL_ROOT=/build/root-$N >"$O/$N-install.log" 2>&1 || true; else make install INSTALL_ROOT=/build/root-$N >"$O/$N-install.log" 2>&1 || return 33; fi; return 0; }
build cli --enable-cli --disable-cgi; echo $? >"$O/cli.exit"; build cgi --disable-cli --enable-cgi --enable-fastcgi --enable-force-cgi-redirect; echo $? >"$O/cgi.exit"; build apache2 --with-apxs2=/usr/bin/apxs2 --disable-cli; echo $? >"$O/apache2.exit"; mkdir -p "$O/apache-modules"; for x in mysql gd curl mcrypt mhash; do cp /build/apache2/php-4.4.9/modules/$x.so "$O/apache-modules/" || echo "missing apache2 module $x" >>"$O/apache-modules.err"; done; ls -la "$O/apache-modules" >"$O/apache-modules.txt"; cp -a /build/root-cli "$O/" 2>/dev/null || true; cp -a /build/root-cgi "$O/" 2>/dev/null || true; cp -a /build/root-apache2 "$O/" 2>/dev/null || true; echo DONE >"$O/DONE"






