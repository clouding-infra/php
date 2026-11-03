#!/bin/bash
# php-repos.clouding.io SAPI test in a fresh Debian/Ubuntu container: installs every phpX.Y-* package of the release
# (local: /r = out/<release> build directory; else the live repo) plus Apache, and runs /t/modtest.php under CLI, CGI, FastCGI
# (php-cgi -b), FPM and mod_php. usage: sapitest-deb.sh <X.Y> [local|live]
v=$1; MODE=${2:-live}; export DEBIAN_FRONTEND=noninteractive LANG=C
if [ -f /etc/lsb-release ]; then . /etc/lsb-release; C=$DISTRIB_CODENAME; else C=$(sed -n 's/^VERSION_CODENAME=//p' /etc/os-release); [ -n "$C" ] || C=$(sed -n 's/.*(\(.*\)).*/\1/p' /etc/os-release | head -1); fi
case $C in wheezy) D=debian;; jessie|stretch|buster|bullseye|bookworm|trixie) D=debian;; *) D=ubuntu;; esac
# (EOL Ubuntu releases live on old-releases.ubuntu.com)
if [ "$C" = precise ]; then sed -i -E 's#http://(archive|security).ubuntu.com/ubuntu#http://old-releases.ubuntu.com/ubuntu#' /etc/apt/sources.list; fi
apt-get update -q >/dev/null 2>&1; apt-get -y -q install --no-install-recommends ca-certificates curl dpkg-dev >/dev/null 2>&1
SUITE=$C; [ "$C" = precise ] && SUITE=precise
case $C in wheezy|precise|trusty|jessie|xenial|stretch) S=http;; *) S=https;; esac
if [ "$MODE" = local ]; then
  mkdir /r2; cp /r/php$v/packages/*.deb /r/php-defaults/packages/*.deb /r2/; for f in /d/*.deb /r/deps/*.deb /p/php-cldn-*.deb; do [ -f "$f" ] || continue; case $f in *-dev_*|*-doc_*) ;; *) cp $f /r2/;; esac; done 2>/dev/null
  # (/pe mounted = the release's PECL build output (pecl/out/<release>): its phpX.Y-<ext> packages and private libraries too)
  if [ -d /pe ]; then cp /pe/*/packages/php$v-*.deb /pe/privlibs/php-cldn-*.deb /r2/ 2>/dev/null; rm -f /r2/php-cldn-*-dev_*; fi
  rm -f /r2/*-dbgsym_* /r2/*-build-deps_*; (cd /r2 && dpkg-scanpackages . /dev/null > Packages 2>/dev/null)
  echo "deb [trusted=yes] file:/r2 ./" > /etc/apt/sources.list.d/local.list
else
  curl -fsS $S://php-repos.clouding.io/php-repos.clouding.io.gpg -o /etc/apt/trusted.gpg.d/php-repos.clouding.io.gpg
  A=""; case $C in wheezy|precise) A="[arch=amd64] ";; esac
  echo "deb $A$S://php-repos.clouding.io/$D $SUITE php$v deps" > /etc/apt/sources.list.d/php-repos.clouding.io.list
fi
apt-get update -q >/tmp/u.log 2>&1 || { tail -5 /tmp/u.log; echo SAPITEST_FAIL apt-update; exit 1; }
PK=$(apt-cache search --names-only "^php$v-" | awk '{print $1}' | grep -vE 'dbgsym|-dev$|-build-deps' | sort -u | tr '\n' ' ')
# (live mode: only the packages this repository publishes; the release's own phpX.Y packages, e.g. Ubuntu focal's
# php7.4-*, are a different build and cannot be co-installed with ours)
if [ "$MODE" != local ]; then PK=$(for p in $PK; do apt-cache policy $p | grep -q 'php-repos.clouding.io' && echo $p; done | tr '\n' ' '); fi
# (only the binaries of the PHP build itself, source package php$v: the Sury-mirror suites also carry PECL extensions,
# some mutually exclusive, e.g. apcu/yac or gmagick/imagick)
PK=$(for p in $PK; do s=$(apt-cache show --no-all-versions $p 2>/dev/null | sed -n 's/^Source: \([^ ]*\).*/\1/p' | head -1); [ "${s:-$p}" = "php$v" ] && echo $p; done | tr '\n' ' ')
# (Apache 2.2 releases: prefork MPM package; 2.4: apache2)
case $C in wheezy|precise) AP="apache2-mpm-prefork";; *) AP="apache2";; esac
FC=libfcgi-bin; apt-cache show libfcgi-bin >/dev/null 2>&1 || FC=libfcgi0ldbl
apt-get -y -q install --no-install-recommends $PK libapache2-mod-php$v $AP $FC >/tmp/i.log 2>&1 || { tail -20 /tmp/i.log; echo SAPITEST_FAIL install; exit 1; }
echo "installed: $(echo $PK | wc -w) packages: $PK"
# (with /pe: also a set of PECL extensions that can be loaded together (no alternatives of each other, e.g. not gmagick
# next to imagick, yac next to apcu, openswoole next to swoole), those built for this version, so modtest exercises them
# under every SAPI)
if [ -d /pe ]; then PX=""; for e in apcu igbinary msgpack redis memcached imagick mongodb yaml uuid zstd lz4 brotli snappy ds decimal ast \
    mailparse oauth ssh2 gnupg raphf amqp rdkafka solr stomp uploadprogress geoip maxminddb protobuf zmq; do
    # (local mode: only our build's own packages (candidate from /r2), not a distribution package of that name, e.g.
    # Debian 9's own php-imagick providing php7.0-imagick)
    apt-cache show php$v-$e >/dev/null 2>&1 && { [ "$MODE" != local ] || apt-cache policy php$v-$e | grep -q 'file:/r2'; } && PX="$PX php$v-$e"; done
  apt-get -y -q install --no-install-recommends $PX >/tmp/ix.log 2>&1 || { tail -20 /tmp/ix.log; echo SAPITEST_FAIL install-pecl; exit 1; }
  echo "installed PECL: $(echo $PX | wc -w) packages:$PX"
  # (their modules, from the extension= lines of their ini files: modtest checks each is loaded in every SAPI)
  for p in $PX; do for i in $(dpkg -L $p | grep '/mods-available/.*\.ini$'); do sed -n -E 's/^ *(zend_)?extension *= *"?([^" ]*)"?.*/\2/p' $i; done; done | sed 's#.*/##; s/\.so$//' | sort -u > /tmp/modtest-expect.txt
  chmod 644 /tmp/modtest-expect.txt; echo "expected modules: $(tr '\n' ' ' < /tmp/modtest-expect.txt)"; fi
W=/var/www/html; [ -d $W ] || W=/var/www; mkdir -p $W; cp /t/modtest.php $W/modtest.php; chmod 644 $W/modtest.php
R=0; res() { if echo "$2" | grep -q '^MODTEST_OK'; then echo "SAPI $1: $(echo "$2" | grep '^MODTEST_OK')"; else echo "SAPI $1: FAILED"; echo "$2" | grep -E 'FAIL|rror|arning' | head -20; R=1; fi; }
# CLI
res cli "$(php$v /t/modtest.php 2>&1)"
# CGI
res cgi "$(REDIRECT_STATUS=200 GATEWAY_INTERFACE=CGI/1.1 REQUEST_METHOD=GET SCRIPT_FILENAME=$W/modtest.php SCRIPT_NAME=/modtest.php php-cgi$v 2>&1)"
fcgi() { REDIRECT_STATUS=200 GATEWAY_INTERFACE=CGI/1.1 REQUEST_METHOD=GET SCRIPT_FILENAME=$W/modtest.php SCRIPT_NAME=/modtest.php \
  REQUEST_URI=/modtest.php SERVER_SOFTWARE=t SERVER_NAME=localhost SERVER_PORT=80 SERVER_PROTOCOL=HTTP/1.1 REMOTE_ADDR=127.0.0.1 \
  cgi-fcgi -bind -connect "$1" 2>&1; }
# FastCGI (php-cgi as a FastCGI server)
php-cgi$v -b 127.0.0.1:9099 & CG=$!; sleep 2; res fastcgi "$(fcgi 127.0.0.1:9099)"; kill $CG 2>/dev/null
# FPM
FPMBIN=$(ls /usr/sbin/php-fpm$v /usr/sbin/php$v-fpm 2>/dev/null | head -1)
mkdir -p /run/php /var/run/php; $FPMBIN -t 2>&1 | grep -v '^$' | tail -1
$FPMBIN -D; sleep 2; SOCK=$(grep -h '^listen *=' /etc/php/$v/fpm/pool.d/*.conf 2>/dev/null | head -1 | sed 's/^listen *= *//')
echo "fpm listen: $SOCK"; res fpm "$(fcgi $SOCK)"
# mod_php (Apache)
if [ -x /usr/sbin/a2query ] && ! a2query -m php$v >/dev/null 2>&1; then a2dismod -f mpm_event mpm_worker >/dev/null 2>&1; a2enmod mpm_prefork php$v >/dev/null 2>&1; fi
[ -e /etc/apache2/mods-enabled/php$v.load ] || a2enmod php$v >/dev/null 2>&1
apache2ctl -t 2>&1 | tail -1; (service apache2 start || apache2ctl start) >/dev/null 2>&1; sleep 2
res mod_php "$(curl -s --max-time 60 http://127.0.0.1/modtest.php)"
[ "$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1/x.phps)" != 200 ] && echo "phps: not served (ok)"
[ $R = 0 ] && echo "SAPITEST_OK $C php$v" || echo "SAPITEST_FAIL $C php$v"
