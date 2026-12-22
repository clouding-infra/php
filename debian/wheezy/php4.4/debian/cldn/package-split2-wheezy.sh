#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive LANG=C
apt-get update >/work/pkg-apt.log 2>&1
apt-get -y install --no-install-recommends dpkg-dev gcc libmysqlclient18 libmhash2 libmcrypt4 libxpm4 libjpeg8 libcurl3 libssl1.0.0 fakeroot apache2-mpm-prefork >/work/pkg-apt-install.log 2>&1
P=/work/pkg3; V=4.4.9-1+debian7.1+cldn${CLDN_N:-4}; O=${CLDN_OUT:-/work/split-out}; R=$O/root-cli; C=$O/root-cgi; A=$O/root-apache2; rm -rf "$P"/* /work/debwork /tmp/php4-src; mkdir -p "$P" /work/debwork /tmp/php4-src; tar -xjf /work/src/php-4.4.9.tar.bz2 -C /tmp/php4-src --strip-components=1
mk(){ mkdir -p "$P/$1/DEBIAN"; }
for n in common cli cgi dev mysql gd curl mcrypt mhash; do mk php4-cldn${n:+-$n}; done; mk php4-cldn
COMMON="$P/php4-cldn-common"; CLI="$P/php4-cldn-cli"; CGI="$P/php4-cldn-cgi"; DEV="$P/php4-cldn-dev"; AP="$P/libapache2-mod-php4-cldn"
mkdir -p "$COMMON/opt/php4-cldn" "$COMMON/etc/opt/php4-cldn/cli/conf.d" "$COMMON/etc/opt/php4-cldn/cgi/conf.d" "$COMMON/etc/opt/php4-cldn/apache2/conf.d"
cp -a "$R/opt/php4-cldn/lib" "$COMMON/opt/php4-cldn/"; for x in mysql gd curl mcrypt mhash; do rm -f "$COMMON/opt/php4-cldn/lib/php/20020429/$x.so"; done; cp -a "$R/opt/php4-cldn/man" "$COMMON/opt/php4-cldn/" 2>/dev/null || true
for sapi in cli cgi apache2; do cp "$R/opt/php4-cldn/../" 2>/dev/null || true; cp /tmp/php4-src/php.ini-recommended "$COMMON/etc/opt/php4-cldn/$sapi/php.ini"; sed -i 's/^memory_limit[[:space:]]*=.*/memory_limit = 128M/' "$COMMON/etc/opt/php4-cldn/$sapi/php.ini"; printf '%s\n' 'extension_dir = /opt/php4-cldn/lib/php/20020429' >> "$COMMON/etc/opt/php4-cldn/$sapi/php.ini"; done
mkdir -p "$CLI/opt/php4-cldn/bin" "$CGI/opt/php4-cldn/bin" "$DEV/opt/php4-cldn/bin" "$DEV/opt/php4-cldn/include"; cp "$R/opt/php4-cldn/bin/php" "$CLI/opt/php4-cldn/bin/php4"; cp "$C/opt/php4-cldn/bin/php" "$CGI/opt/php4-cldn/bin/php4-cgi"; cp "$R/opt/php4-cldn/bin/php-config" "$DEV/opt/php4-cldn/bin/"; cp "$R/opt/php4-cldn/bin/phpize" "$DEV/opt/php4-cldn/bin/"; cp -a "$R/opt/php4-cldn/include/php" "$DEV/opt/php4-cldn/include/"
mkdir -p "$AP/DEBIAN" "$AP/usr/lib/apache2/modules" "$AP/etc/apache2/mods-available"; cp "$A/usr/lib/apache2/modules/libphp4.so" "$AP/usr/lib/apache2/modules/libphp4-cldn.so";cat > "$AP/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = configure ]; then
  a2dismod mpm_event >/dev/null 2>&1 || true
  a2enmod mpm_prefork >/dev/null 2>&1 || true
  a2enmod php4-cldn >/dev/null 2>&1 || true
  if pidof apache2 >/dev/null 2>&1; then
    # Full restart once on configure when running (configtest-guarded); avoids pre-cldn9 reload crash and fresh-enable single-pass reload crash.
    if apache2ctl configtest >/dev/null 2>&1; then
      _old_pid=$(cat /var/run/apache2/apache2.pid /var/run/apache2.pid 2>/dev/null | head -n 1 || true)
      service apache2 restart >/dev/null 2>&1 || true
      _i=0
      while [ "$_i" -lt 10 ]; do
        sleep 1
        _cur_pid=$(cat /var/run/apache2/apache2.pid /var/run/apache2.pid 2>/dev/null | head -n 1 || true)
        if [ -n "$_cur_pid" ] && [ "$_cur_pid" != "$_old_pid" ] && kill -0 "$_cur_pid" 2>/dev/null; then
          break
        fi
        _i=$((_i + 1))
      done
      if ! pidof apache2 >/dev/null 2>&1; then
        service apache2 start >/dev/null 2>&1 || true
      fi
    else
      echo "libapache2-mod-php4-cldn: apache2ctl configtest failed; skipping Apache restart" >&2
    fi
  fi
fi
exit 0
EOF
cat > "$AP/DEBIAN/prerm" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = remove ] || [ "$1" = deconfigure ]; then a2dismod php4-cldn >/dev/null 2>&1 || true; fi
exit 0
EOF
cat > "$AP/DEBIAN/postrm" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = remove ] || [ "$1" = purge ]; then a2dismod php4-cldn >/dev/null 2>&1 || true; fi
exit 0
EOF
chmod 755 "$AP/DEBIAN/postinst" "$AP/DEBIAN/prerm" "$AP/DEBIAN/postrm"
printf '%s\n' 'LoadModule php4_module /usr/lib/apache2/modules/libphp4-cldn.so' > "$AP/etc/apache2/mods-available/php4-cldn.load"; printf '%s\n' 'AddType application/x-httpd-php .php .phtml .php3' 'AddType application/x-httpd-php-source .phps' > "$AP/etc/apache2/mods-available/php4-cldn.conf"
for ext in mysql gd curl mcrypt mhash; do mkdir -p "$P/php4-cldn-$ext/opt/php4-cldn/lib/php/20020429/apache2"; cp "$R/opt/php4-cldn/lib/php/20020429/$ext.so" "$P/php4-cldn-$ext/opt/php4-cldn/lib/php/20020429/"; cp "$O/apache-modules/$ext.so" "$P/php4-cldn-$ext/opt/php4-cldn/lib/php/20020429/apache2/"; for sapi in cli cgi; do mkdir -p "$P/php4-cldn-$ext/etc/opt/php4-cldn/$sapi/conf.d"; printf 'extension_dir = /opt/php4-cldn/lib/php/20020429\nextension=%s.so\n' "$ext" > "$P/php4-cldn-$ext/etc/opt/php4-cldn/$sapi/conf.d/$ext.ini"; done; mkdir -p "$P/php4-cldn-$ext/etc/opt/php4-cldn/apache2/conf.d"; printf 'extension_dir = /opt/php4-cldn/lib/php/20020429/apache2\nextension=%s.so\n' "$ext" > "$P/php4-cldn-$ext/etc/opt/php4-cldn/apache2/conf.d/$ext.ini"; done
ctrl(){ pkg=$1; shift; deps=$*; printf '%s\n' "Package: $pkg" 'Source: php4-cldn' "Version: $V" 'Section: php' 'Priority: optional' 'Architecture: amd64' 'Maintainer: clouding.io <soporte@clouding.io>' "Depends: $deps" 'Description: PHP 4.4.9 split package' ' PHP 4.4.9 split package for Debian 7 wheezy (also Ubuntu 12.04 precise).' > "$P/$pkg/DEBIAN/control"; }
ctrl php4-cldn-common 'libc6 (>= 2.13)'
ctrl php4-cldn-cli "php4-cldn-common (= $V), libssl1.0.0, libbz2-1.0, zlib1g"
ctrl php4-cldn-cgi "php4-cldn-common (= $V), libssl1.0.0, libbz2-1.0, zlib1g"
ctrl php4-cldn-dev "php4-cldn-common (= $V)"
ctrl libapache2-mod-php4-cldn "php4-cldn-common (= $V), apache2-mpm-prefork | apache2-mpm-itk, apache2.2-common, libssl1.0.0"
for ext in mysql gd curl mcrypt mhash; do case "$ext" in mysql) libs="libmysqlclient18";; gd) libs="libjpeg8, libpng12-0, libxpm4";; curl) libs="libcurl3";; mcrypt) libs="libmcrypt4";; mhash) libs="libmhash2";; esac; deps="php4-cldn-common (= $V), $libs"; ctrl php4-cldn-$ext "$deps"; done
ctrl php4-cldn "php4-cldn-cli (= $V), php4-cldn-cgi (= $V), php4-cldn-dev (= $V), libapache2-mod-php4-cldn (= $V), php4-cldn-mysql (= $V), php4-cldn-gd (= $V), php4-cldn-curl (= $V), php4-cldn-mcrypt (= $V), php4-cldn-mhash (= $V)"
# add computed library dependencies
for pkg in php4-cldn-cli php4-cldn-cgi libapache2-mod-php4-cldn php4-cldn-mysql php4-cldn-gd php4-cldn-curl php4-cldn-mcrypt php4-cldn-mhash; do find "$P/$pkg" -type f \( -name '*.so' -o -name 'php4' -o -name 'php4-cgi' \) -print0 | xargs -0 -r dpkg-shlibdeps -O --ignore-missing-info -e >"/tmp/$pkg.dep" 2>&1 || true; dep=$(sed -n 's/^shlibs:Depends=//p' "/tmp/$pkg.dep" | head -1); [ -z "$dep" ] || sed -i "/^Depends:/s/$/, $dep/" "$P/$pkg/DEBIAN/control"; done
for c in "$P"/*/DEBIAN/control; do sed -i -e "s/libxml2 (>= 2.8.0)/libxml2 (>= 2.7.8)/g" -e "s/liblzma5 (>= 5.1.1alpha+20120614)/liblzma5 (>= 5.1.1alpha+20110809)/g" "$c"; done
for d in "$P"/*; do [ -d "$d/DEBIAN" ] || continue; fakeroot dpkg-deb --build "$d" "$P/$(basename "$d")_${V}_amd64.deb" >/dev/null; done
sha256sum "$P"/*.deb > "$P/SHA256SUMS"; for f in "$P"/*.deb; do dpkg-deb -I "$f" > "$P/$(basename "$f" .deb).dpkg-deb-I.txt"; done




