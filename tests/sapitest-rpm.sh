#!/bin/bash
# php-repos.clouding.io SAPI test for the Remi-layout SCL packages (EL6-EL10, Fedora), run in the container after the
# website script has configured the repositories: installs every phpXY-php-* package plus httpd and fcgi, and runs
# /t/modtest.php under CLI, CGI, FastCGI (php-cgi -b), FPM and mod_php. usage: sapitest-rpm.sh <XY e.g. 74>
V=$1; P=php$V; R=/opt/remi/$P/root; PM=dnf; command -v dnf >/dev/null 2>&1 || PM=yum
EL=$(rpm -E '%{?rhel}'); FED=$(rpm -E '%{?fedora}')
[ -z "$FED" ] && [ "$EL" -ge 7 ] && $PM -y -q install epel-release >/dev/null 2>&1
# (only the binaries of the PHP build itself, source RPM phpXY-php: the repository also carries PECL extensions, some of
# them alternatives of each other, e.g. two rdkafka builds)
[ "$PM" = yum ] && yum -y -q install yum-utils >/dev/null 2>&1
rq() { if [ "$PM" = dnf ]; then dnf -q repoquery --qf '%{name} %{sourcerpm}\n' "$@"; else repoquery -q --qf '%{name} %{sourcerpm}' "$@"; fi; }
# (also phpXY-php itself: the Apache module)
PK=$(rq "$P-php" "$P-php-*" 2>/dev/null | awk -v s="^$P-php-[0-9]" '$2 ~ s {print $1}' | grep -vE 'debuginfo|debugsource|-devel$|-dbg$' | sort -u | tr '\n' ' ')
$PM -y -q install $PK httpd fcgi curl >/tmp/i.log 2>&1 || $PM -y -q install --skip-broken $PK httpd fcgi curl >>/tmp/i.log 2>&1 || { tail -20 /tmp/i.log; echo SAPITEST_FAIL install; exit 1; }
echo "installed: $(rpm -qa "$P-php-*" | wc -l) packages"
W=/var/www/html; mkdir -p $W; cp /t/modtest.php $W/modtest.php; chmod 644 $W/modtest.php
RC=0; res() { if echo "$2" | grep -q '^MODTEST_OK'; then echo "SAPI $1: $(echo "$2" | grep '^MODTEST_OK')"; else echo "SAPI $1: FAILED"; echo "$2" | grep -E 'FAIL|rror|arning' | head -20; RC=1; fi; }
res cli "$($R/usr/bin/php /t/modtest.php 2>&1)"
CGI=$R/usr/bin/php-cgi
res cgi "$(REDIRECT_STATUS=200 GATEWAY_INTERFACE=CGI/1.1 REQUEST_METHOD=GET SCRIPT_FILENAME=$W/modtest.php SCRIPT_NAME=/modtest.php $CGI 2>&1)"
fcgi() { REDIRECT_STATUS=200 GATEWAY_INTERFACE=CGI/1.1 REQUEST_METHOD=GET SCRIPT_FILENAME=$W/modtest.php SCRIPT_NAME=/modtest.php \
  REQUEST_URI=/modtest.php SERVER_SOFTWARE=t SERVER_NAME=localhost SERVER_PORT=80 SERVER_PROTOCOL=HTTP/1.1 REMOTE_ADDR=127.0.0.1 \
  cgi-fcgi -bind -connect "$1" 2>&1; }
$CGI -b 127.0.0.1:9099 & CG=$!; sleep 2; res fastcgi "$(fcgi 127.0.0.1:9099)"; kill $CG 2>/dev/null
FPM=$(ls $R/usr/sbin/php-fpm 2>/dev/null); E=$(ls -d /etc/opt/remi/$P 2>/dev/null || echo /opt/remi/$P/root/etc)
$FPM -t 2>&1 | grep -v '^$' | tail -1
# (FPM listens on 127.0.0.1:90XY or a socket per Remi's pool; mkdir the run dir as systemd would)
mkdir -p /var/opt/remi/$P/run/php-fpm /opt/remi/$P/root/var/run/php-fpm 2>/dev/null; $FPM -D; sleep 2
# (pool file from the package itself: EL9/EL10 php72 use /etc/opt/remi/scls/php72, the others /etc/opt/remi/phpXY)
WWW=$(rpm -ql $P-php-fpm | grep 'php-fpm.d/www.conf$' | head -1)
L=$(grep -h '^listen *=' $WWW | head -1 | sed 's/^listen *= *//'); echo "fpm listen: $L"; res fpm "$(fcgi $L)"
# mod_php: Remi's phpXY-php package provides the httpd module (prefork MPM)
[ -f /etc/httpd/conf.modules.d/00-mpm.conf ] && sed -i -E 's/^(LoadModule mpm_(event|worker)_module)/#\1/; s/^#(LoadModule mpm_prefork_module)/\1/' /etc/httpd/conf.modules.d/00-mpm.conf
ls /etc/httpd/conf.d/ | grep -i php | tr '\n' ' '; echo
httpd -t 2>&1 | tail -1; httpd -k start >/dev/null 2>&1; sleep 2
res mod_php "$(curl -s --max-time 60 http://127.0.0.1/modtest.php)"
[ $RC = 0 ] && echo "SAPITEST_OK el${EL}${FED:+fc$FED} $P" || echo "SAPITEST_FAIL el${EL}${FED:+fc$FED} $P"
