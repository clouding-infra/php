# PECL extensions: Debian 7 (Wheezy)

Built from Ondřej Surý's PECL source packages (sources/pecl/sury), every PHP version we publish, private copies (php-cldn-*) of the libraries this release lacks or has too old (build/pecl/privlibs).

Install: `apt-get install phpX.Y-<extension>` from the php-repos.clouding.io suite of this release.

| Source package | Version | PHP versions | Private libraries |
|---|---|---|---|
| php-amqp | 2.2.0-1+debian7.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-rabbitmq |
| php-amqp-1 | 1.11.0-1+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 | php-cldn-rabbitmq |
| php-apcu | 5.1.22+4.0.11-2+debian7.1+cldn1<br>5.1.28-2+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-pcre2 |
| php-apcu-bc | 1.0.5-24+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-ast | 1.1.3-2+debian7.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ast-1-0 | 1.0.16-5+debian7.1+cldn1 | 7.0, 7.1 | - |
| php-decimal | 1.5.0-5+debian7.1+cldn1<br>1.5.3-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-mpdecimal |
| php-dio | 0.3.0-2+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-dio-2 | 0.2.2-1+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-ds | 1.6.0-2+debian7.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ds-1 | 1.3.0-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3 | - |
| php-excimer | 1.2.6-1+debian7.1+cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-gearman | 2.1.4-4+debian7.1+cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-gearman |
| php-gearman-1 | 1.1.2-1+debian7.1+cldn1 | 5.6 | php-cldn-gearman |
| php-gearman-2 | 2.1.3-2+debian7.1+cldn1 | 7.0 | php-cldn-gearman |
| php-geoip | 1.1.1+repack1-7+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-gmagick | 2.0.6~rc1++-6+debian7.1+cldn1<br>2.0.6~rc1++-7+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-graphicsmagick |
| php-gmagick-1 | 1.1.7~rc3-2+debian7.1+cldn1 | 5.6 | php-cldn-graphicsmagick |
| php-gnupg | 1.5.4-2+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-gpgme |
| php-igbinary | 3.2.16-6+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-igbinary-2 | 2.0.8-1+debian7.1+cldn1 | 5.6 | - |
| php-imagick | 3.8.1-1+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-imagemagick |
| php-imap | 1.0.3-2+debian7.1+cldn1 | 8.4, 8.5 | - |
| php-inotify | 3.0.1-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-inotify-0 | 0.1.6-1+debian7.1+cldn1 | 5.6 | - |
| php-lua | 2.0.7++-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-lua-1 | 1.1.0-1+debian7.1+cldn1 | 5.6 | - |
| php-lz4 | 0.6.0-1+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-lz4 |
| php-mailparse | 3.1.9-2+debian7.1+cldn1 | 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-mailparse-2 | 2.1.7~dev20160128-1+debian7.1+cldn1 | 5.6 | - |
| php-mailparse-3 | 3.1.3-1+debian7.1+cldn1 | 7.0, 7.1, 7.2 | - |
| php-maxminddb | 1.13.1-2+debian7.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-maxminddb |
| php-mcrypt | 1.0.9-2+debian7.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-memcache | 8.2-7+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-memcache-3 | 3.0.9~20170802.e702b5f9+-1+debian7.1+cldn1 | 5.6 | - |
| php-memcache-4 | 4.0.5.2-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-memcached | 3.4.0-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-memcached |
| php-memcached-2 | 2.2.0-1+debian7.1+cldn1 | 5.6 | php-cldn-memcached |
| php-mongo | 1.6.16+reimport-1+debian7.1+cldn1 | 5.6 | - |
| php-mongodb | 2.5.3-1+debian7.1+cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-zstd |
| php-mongodb-1-11 | 1.11.1-7+debian7.1+cldn1 | 7.1 | php-cldn-zstd |
| php-mongodb-1-16 | 1.16.2-6+debian7.1+cldn1 | 7.2, 7.3 | php-cldn-zstd |
| php-mongodb-1-20 | 1.20.1-5+debian7.1+cldn1 | 7.4, 8.0 | php-cldn-zstd |
| php-mongodb-1-7 | 1.7.5-5+debian7.1+cldn1 | 5.6 | php-cldn-zstd |
| php-mongodb-1-9 | 1.9.2-6+debian7.1+cldn1 | 7.0 | php-cldn-zstd |
| php-msgpack | 3.0.0-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-msgpack-5 | 0.5.7-2+debian7.1+cldn1 | 5.6 | - |
| php-mysqlnd-ms | 1.6.0+svn333622-19+debian7.1+cldn1 | 5.6 | - |
| php-oauth | 2.0.10-2+debian7.1+cldn1<br>2.0.9-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-oauth-1 | 1.2.3-1+debian7.1+cldn1 | 5.6 | - |
| php-openswoole | 25.2.0-6+debian7.1+cldn1 | 8.4 | php-cldn-cares, php-cldn-curl, php-cldn-libpq |
| php-opentelemetry | 1.1.3-1+debian7.1+cldn1<br>1.2.1-2+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-pcov | 1.0.12-2+debian7.1+cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-pecl-http | 4.3.1-1+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-curl, php-cldn-icu |
| php-pecl-http-2 | 2.6.0-1+debian7.1+cldn1 | 5.6 | php-cldn-idn2 |
| php-pecl-http-3 | 3.2.4-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | php-cldn-icu, php-cldn-idn2 |
| php-phalcon | 5.9.3-1+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4 | - |
| php-phalcon3 | 3.4.5-8+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 | - |
| php-phalcon4 | 4.1.3-2+debian7.1+cldn1 | 7.2, 7.3, 7.4 | - |
| php-phalcon5 | 5.1.2-1+debian7.1+cldn1<br>5.20.3-1+debian7.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3 | - |
| php-pq | 2.2.3-7+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-libpq |
| php-propro | 2.1.0++-1+debian7.1+cldn1<br>2.1.0++-3+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2 | - |
| php-propro-1 | 1.0.2-1+debian7.1+cldn1 | 5.6 | - |
| php-protobuf | 3.23.2-1+debian7.1+cldn1<br>4.33.2-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-protobuf-5 | 3.12.4-1+debian7.1+cldn1 | 5.6 | - |
| php-protobuf-8 | 3.25.8-1+debian7.1+cldn1 | 8.0 | - |
| php-ps | 1.4.4++-5+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-gd |
| php-ps-1-3 | 1.3.7-1+debian7.1+cldn1 | 5.6 | php-cldn-gd |
| php-pspell | 1.0.1-4+debian7.1+cldn1 | 8.4, 8.5 | - |
| php-psr | 1.2.0-10+debian7.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-radius | 1.4.0~b1-25+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-raphf | 2.0.2-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-raphf-1 | 1.1.2-1+debian7.1+cldn1 | 5.6 | - |
| php-rdkafka | 6.0.5-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-rdkafka |
| php-redis | 6.3.0-2+debian7.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-lz4, php-cldn-zstd |
| php-redis-4 | 4.3.0-2+debian7.1+cldn1 | 5.6 | php-cldn-lz4, php-cldn-zstd |
| php-redis-5 | 5.3.7-2+debian7.1+cldn1 | 7.0, 7.1 | php-cldn-lz4, php-cldn-zstd |
| php-redis-6 | 6.0.2-3+debian7.1+cldn1 | 7.2, 7.3 | php-cldn-lz4, php-cldn-zstd |
| php-rrd | 2.0.4-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-rrd-1 | 1.1.3-1+debian7.1+cldn1 | 5.6 | - |
| php-smbclient | 1.1.2-4+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-sodium | 2.0.23-11+debian7.1+cldn1 | 7.0, 7.1 | - |
| php-solr | 2.6.0++-1+debian7.1+cldn1<br>2.9.1-1+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-curl, php-cldn-libxml2 |
| php-solr-2-4 | 2.4.0-1+debian7.1+cldn1 | 5.6 | - |
| php-sqlsrv | 5.12.0-3+debian7.1+cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ssh2 | 1.4.1-5+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-libssh2 |
| php-ssh2-0 | 0.13-1+debian7.1+cldn1 | 5.6 | php-cldn-libssh2 |
| php-stomp | 2.0.3-7+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-stomp-5 | 1.0.9-1+debian7.1+cldn1 | 5.6 | - |
| php-swoole | 6.2.3-1+debian7.1+cldn1 | 8.4, 8.5 | php-cldn-cares, php-cldn-curl, php-cldn-libpq, php-cldn-sqlite3, php-cldn-zstd |
| php-swoole-4 | 4.8.13-1+debian7.1+cldn1 | 7.2, 7.3, 7.4 | - |
| php-swoole-4-3 | 4.3.6-1+debian7.1+cldn1 | 7.0 | - |
| php-swoole-4-5 | 4.5.11-1+debian7.1+cldn1 | 7.1 | - |
| php-uopz | 7.1.1++-5+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-uopz-6 | 6.1.2-1+debian7.1+cldn1 | 7.1, 7.2, 7.3, 7.4 | - |
| php-uploadprogress | 2.0.2++-5+debian7.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-uploadprogress-1 | 1.1.4-2+debian7.1+cldn1 | 5.6, 7.0, 7.1 | - |
| php-uuid | 1.3.0-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-vips | 1.0.13-4+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-glib, php-cldn-vips |
| php-xhprof | 2.3.10-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-xhprof-0 | 0.9.4-1+debian7.1+cldn1 | 5.6 | - |
| php-xlswriter | 1.5.8-2+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-xmlrpc | 1.0.0~rc3-11+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-libxml2 |
| php-yac | 2.3.1++-5+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-yac-0 | 0.9.2-1+debian7.1+cldn1 | 5.6 | - |
| php-yaml | 2.3.0-2+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-yaml-1 | 1.3.2-1+debian7.1+cldn1 | 5.6 | - |
| php-yaml-2-0 | 2.0.4-1+debian7.1+cldn1 | 7.0 | - |
| php-yaml-2-2 | 2.2.3-1+debian7.1+cldn1 | 7.1, 7.2, 7.3, 7.4 | - |
| php-zmq | 1.1.3-32+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-zeromq |
| php-zstd | 0.11.0-2+debian7.1+cldn1<br>0.15.2-2+debian7.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-zstd |
| tideways | 5.0.4-16+debian7.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2 | - |
| xcache | 3.2.0-11+debian7.1+cldn1 | 5.6 | - |
| xdebug | 3.5.3-1+debian7.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| xdebug-2-5 | 2.5.5-1+debian7.1+cldn1 | 5.6 | - |
| xdebug-2-8 | 2.8.1-1+debian7.1+cldn1 | 7.0 | - |
| xdebug-2-9 | 2.9.8-1+debian7.1+cldn1 | 7.1 | - |
| xdebug-3-1 | 3.1.6-1+debian7.1+cldn1 | 7.2, 7.3, 7.4 | - |

## Our changes per source package

### php-amqp

- Rebuild of Sury 2.2.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-librabbitmq-
- dir=/usr/lib/php-cldn/rabbitmq (private php-cldn-rabbitmq). Build-
- env: linked with librt (glibc 2.13 has clock_gettime there). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-rabbitmq (instead of librabbitmq-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-amqp-1

- Rebuild of Sury 1:1.11.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-librabbitmq-
- dir=/usr/lib/php-cldn/rabbitmq (private php-cldn-rabbitmq). Build-
- env: linked with librt (glibc 2.13 has clock_gettime there). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-rabbitmq (instead of librabbitmq-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-apcu

- Rebuild of Sury 5.1.22+4.0.11-2+ubuntu22.04.1+deb.sury.org+1 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: built against the private php-cldn-pcre2 (instead of libpcre2-
- dev), linked statically with its symbols hidden (the system library
- is not used or replaced). Build-env: debhelper compat 9 (the newest
- debhelper of this release). Build-env (Debian 7 wheezy): Debian's
- patches applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-
- 3+deb10u1, built in the build container only) because wheezy's patch
- 2.6.1 cannot apply git-style copy diffs; the patches themselves are
- unchanged.
- Rebuild of Sury 5.1.28-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-pcre2 (instead of libpcre2-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-apcu-bc

- Rebuild of Sury 1.0.5-24+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-ast

- Rebuild of Sury 1.1.3-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-ast-1-0

- Rebuild of Sury 1.0.16-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-decimal

- Rebuild of Sury 1.5.0-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-libmpdec-
- path=/usr/lib/php-cldn/mpdecimal (private php-cldn-mpdecimal).
- Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89;
- PHP 8.4's headers and this code are C99). Build-env: built against
- the private php-cldn-mpdecimal (instead of libmpdec-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.
- Rebuild of Sury 1.5.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7

### php-dio

- Rebuild of Sury 0.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-dio-2

- Rebuild of Sury 0.2.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-ds

- Rebuild of Sury 1.6.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-ds-1

- Rebuild of Sury 1:1.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-excimer

- Rebuild of Sury 1.2.6-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-gearman

- Rebuild of Sury 2.1.4-4+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-gearman=/usr/lib/php-
- cldn/gearman (private php-cldn-gearman). Build-env: C compiled with
- -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-gearman
- (instead of libgearman-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-gearman-1

- Rebuild of Sury 1:1.1.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-gearman=/usr/lib/php-
- cldn/gearman (private php-cldn-gearman). Build-env: C compiled with
- -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-gearman
- (instead of libgearman-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-gearman-2

- Rebuild of Sury 2.1.3-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-gearman=/usr/lib/php-
- cldn/gearman (private php-cldn-gearman). Build-env: C compiled with
- -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-gearman
- (instead of libgearman-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-geoip

- Rebuild of Sury 1.1.1+repack1-7+ubuntu22.04.1+deb.sury.org+1 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-gmagick

- Rebuild of Sury 2.0.6~rc1++-6+ubuntu22.04.1+deb.sury.org+1 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: configured with --with-
- gmagick=/usr/lib/php-cldn/graphicsmagick (private php-cldn-
- graphicsmagick). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: built against the private php-cldn-graphicsmagick (instead of
- libgraphicsmagick1-dev; under /usr/lib/php-cldn/graphicsmagick, used
- through the extension's RPATH; the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.
- Rebuild of Sury 2.0.6~rc1++-7+ubuntu22.04.1+deb.sury.org+1 for

### php-gmagick-1

- Rebuild of Sury 1:1.1.7~rc3-2+ubuntu22.04.1+deb.sury.org+1 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: configured with --with-
- gmagick=/usr/lib/php-cldn/graphicsmagick (private php-cldn-
- graphicsmagick). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: built against the private php-cldn-graphicsmagick (instead of
- libgraphicsmagick1-dev; under /usr/lib/php-cldn/graphicsmagick, used
- through the extension's RPATH; the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-gnupg

- Rebuild of Sury 1.5.4-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-gnupg=/usr/lib/php-
- cldn/gpgme (private php-cldn-gpgme). Build-env: C compiled with -
- std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-gpgme
- (instead of libgpgme-dev), linked statically with its symbols hidden
- (the system library is not used or replaced). Build-env: debhelper
- compat 9 (the newest debhelper of this release). Build-env (Debian 7
- wheezy): Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-igbinary

- Rebuild of Sury 3.2.16-6+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-igbinary-2

- Rebuild of Sury 1:2.0.8-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-imagick

- Rebuild of Sury 3.8.1-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: ImageMagick from the private php-cldn-
- imagemagick (Debian 12's security-maintained ImageMagick 6.9.11.60
- under /usr/lib/php-cldn/imagemagick, used through the extension's
- RPATH; the system ImageMagick is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-imap

- Rebuild of Sury 3:1.0.3-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: krb5.pc / krb5-gssapi.pc generated from wheezy's
- krb5-config (Kerberos 1.10 ships none). Build-env: C compiled with -
- std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: debhelper compat 9 (the newest debhelper
- of this release). Build-env (Debian 7 wheezy): Debian's patches
- applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1,
- built in the build container only) because wheezy's patch 2.6.1
- cannot apply git-style copy diffs; the patches themselves are
- unchanged.

### php-inotify

- Rebuild of Sury 3.0.1-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-inotify-0

- Rebuild of Sury 1:0.1.6-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-lua

- Rebuild of Sury 2.0.7++-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-lua-1

- Rebuild of Sury 1:1.1.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-lz4

- Rebuild of Sury 0.6.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-lz4-
- includedir=/usr/lib/php-cldn/lz4 (private php-cldn-lz4). Build-env:
- C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: built against the private
- php-cldn-lz4 (instead of liblz4-dev), linked statically with its
- symbols hidden (the system library is not used or replaced). Build-
- env: debhelper compat 9 (the newest debhelper of this release).
- Build-env (Debian 7 wheezy): Debian's patches applied with GNU patch
- 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the build
- container only) because wheezy's patch 2.6.1 cannot apply git-style
- copy diffs; the patches themselves are unchanged.

### php-mailparse

- Rebuild of Sury 3.1.9-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-mailparse-2

- Rebuild of Sury 1:2.1.7~dev20160128-1+ubuntu22.04.1+deb.sury.org+1
- for Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mailparse-3

- Rebuild of Sury 1:3.1.3-1+ubuntu22.04.1+deb.sury.org+3 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-maxminddb

- Rebuild of Sury 1.13.1-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-maxminddb (instead of libmaxminddb-
- dev), linked statically with its symbols hidden (the system library
- is not used or replaced). Build-env: debhelper compat 9 (the newest
- debhelper of this release). Build-env (Debian 7 wheezy): Debian's
- patches applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-
- 3+deb10u1, built in the build container only) because wheezy's patch
- 2.6.1 cannot apply git-style copy diffs; the patches themselves are
- unchanged.

### php-mcrypt

- Rebuild of Sury 3:1.0.9-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-memcache

- Rebuild of Sury 8.2-7+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-memcache-3

- Rebuild of Sury 1:3.0.9~20170802.e702b5f9+-
- 1+ubuntu22.04.1+deb.sury.org+1 for Debian 7 wheezy (php-
- repos.clouding.io), for the PHP versions of this release. Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-memcache-4

- Rebuild of Sury 1:4.0.5.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian
- 7 wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-memcached

- Rebuild of Sury 3.4.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-libmemcached-
- dir=/usr/lib/php-cldn/memcached (private php-cldn-memcached). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-memcached (instead of libmemcached-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-memcached-2

- Rebuild of Sury 1:2.2.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-libmemcached-
- dir=/usr/lib/php-cldn/memcached (private php-cldn-memcached). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-memcached (instead of libmemcached-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongo

- Rebuild of Sury 1.6.16+reimport-1+ubuntu22.04.1+deb.sury.org+2 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongodb

- Rebuild of Sury 2.5.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongodb-1-11

- Rebuild of Sury 1:1.11.1-7+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongodb-1-16

- Rebuild of Sury 1.16.2-6+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongodb-1-20

- Rebuild of Sury 1.20.1-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongodb-1-7

- Rebuild of Sury 1:1.7.5-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-mongodb-1-9

- Rebuild of Sury 1:1.9.2-6+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-msgpack

- Rebuild of Sury 1:3.0.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-msgpack-5

- Rebuild of Sury 1:0.5.7-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-mysqlnd-ms

- Rebuild of Sury 1.6.0+svn333622-19+ubuntu22.04.1+deb.sury.org+1 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).
- Build-env (Debian 7 wheezy): Debian's patches applied with GNU patch
- 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the build
- container only) because wheezy's patch 2.6.1 cannot apply git-style
- copy diffs; the patches themselves are unchanged.

### php-oauth

- Rebuild of Sury 2.0.10-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.
- Rebuild of Sury 2.0.9-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- release. Our patch: php_mt_rand_range() fallback for PHP 7.0
- (provider.c; the PHP 7.0 module failed to load). Build-env: C
- compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: debhelper compat 9 (the
- newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-oauth-1

- Rebuild of Sury 1:1.2.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-openswoole

- Rebuild of Sury 25.2.0-6+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: curl from the private php-cldn-curl for PHP 8.2
- 8.3 8.4 (as their PHP). Build-env: libpq from the private php-cldn-
- libpq for PHP 8.4 (as their PHP). Not built for PHP  8.2 8.3 (their
- PHP uses a system library older than this extension requires).
- Build-env: configured with --with-postgres=/usr/lib/php-cldn/libpq
- (private php-cldn-libpq). Build-env: compiled with GCC 9.5.0 (Ubuntu
- Toolchain test builds PPA, or on Debian 7 our build-only GCC; build
- container only; the release's GCC is too old for this code), C++
- runtime linked statically and not exported. Build-env: C compiled
- with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and
- this code are C99). Build-env: built against the private php-cldn-
- cares (instead of libc-ares-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-opentelemetry

- Rebuild of Sury 1.1.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (the C99 code fails
- under GCC 4.7/4.8's default gnu89). Build-env: debhelper compat 9
- (the newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.
- Rebuild of Sury 1.2.1-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7

### php-pcov

- Rebuild of Sury 1.0.12-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (the C99 code fails
- under GCC 4.7/4.8's default gnu89). Build-env: debhelper compat 9
- (the newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-pecl-http

- Rebuild of Sury 4.3.1-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: curl from the private php-cldn-curl for PHP 8.0
- 8.1 8.2 8.3 8.4 8.5 (as their PHP). Build-env: icu from the private
- php-cldn-icu for PHP 8.0 8.1 8.2 8.3 8.4 8.5 (as their PHP). Build-
- env: configured with --with-http-libcurl-dir=/tmp/cldn-curlroot
- (curl per PHP version, as its PHP: private php-cldn-curl or the
- system curl). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).
- Build-env (Debian 7 wheezy): Debian's patches applied with GNU patch
- 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the build
- container only) because wheezy's patch 2.6.1 cannot apply git-style
- copy diffs; the patches themselves are unchanged.

### php-pecl-http-2

- Rebuild of Sury 1:2.6.0-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-idn2 (instead of libidn2-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-pecl-http-3

- Rebuild of Sury 1:3.2.4-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: icu from the private php-cldn-icu for PHP 7.4
- (as their PHP), from the system for PHP 7.0 7.1 7.2 7.3 (as theirs).
- Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89;
- PHP 8.4's headers and this code are C99). Build-env: built against
- the private php-cldn-idn2 (instead of libidn2-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-phalcon

- Rebuild of Sury 5.9.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: build-depends on libtool instead of libtool-bin
- (no libtool-bin in this release; the libtool program is in its
- libtool package). Build-env: debhelper compat 9 (the newest
- debhelper of this release). Build-env (Debian 7 wheezy): Debian's
- patches applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-
- 3+deb10u1, built in the build container only) because wheezy's patch
- 2.6.1 cannot apply git-style copy diffs; the patches themselves are
- unchanged.

### php-phalcon3

- Rebuild of Sury 3.4.5-8+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-phalcon4

- Rebuild of Sury 4.1.3-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-phalcon5

- Rebuild of Sury 5.1.2-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: build-depends on libtool instead of libtool-bin
- (no libtool-bin in this release; the libtool program is in its
- libtool package). Build-env: debhelper compat 9 (the newest
- debhelper of this release). Build-env (Debian 7 wheezy): Debian's
- patches applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-
- 3+deb10u1, built in the build container only) because wheezy's patch
- 2.6.1 cannot apply git-style copy diffs; the patches themselves are
- unchanged.
- Rebuild of Sury 5.20.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-pq

- Rebuild of Sury 2.2.3-7+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: libpq from the private php-cldn-libpq for PHP
- 8.4 8.5 (as their PHP), from the system for PHP 7.0 7.1 7.2 7.3 7.4
- 8.0 8.1 8.2 8.3 (as theirs). Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-propro

- Rebuild of Sury 2.1.0++-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Our patch: PHP >= 8.1: convert_to_explicit_type_ex() as PHP
- 8.0 had it (php_propro_api.c; the PHP 8.1/8.2 modules failed to
- load). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to
- gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.
- Rebuild of Sury 2.1.0++-3+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-propro-1

- Rebuild of Sury 1:1.0.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-protobuf

- Rebuild of Sury 3.23.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.
- Rebuild of Sury 4.33.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7

### php-protobuf-5

- Rebuild of Sury 1:3.12.4-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-protobuf-8

- Rebuild of Sury 1:3.25.8-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-ps

- Rebuild of Sury 1.4.4++-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-gd (instead of libgd-dev; under
- /usr/lib/php-cldn/gd, used through the extension's RPATH; the system
- library is not used or replaced). Build-env: debhelper compat 9 (the
- newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-ps-1-3

- Rebuild of Sury 1:1.3.7-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-gd (instead of libgd-dev; under
- /usr/lib/php-cldn/gd, used through the extension's RPATH; the system
- library is not used or replaced). Build-env: debhelper compat 9 (the
- newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-pspell

- Rebuild of Sury 3:1.0.1-4+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-psr

- Rebuild of Sury 1.2.0-10+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Also built for PHP 7.2 (Sury: 7.3 and later), for php7.2-
- phalcon4, which needs it. Our patch: PHP < 7.3:
- zend_register_class_alias_ex() without the persistent argument
- (psr_private.h; built for PHP 7.2). Build-env: C compiled with -
- std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: debhelper compat 9 (the newest debhelper
- of this release). Build-env (Debian 7 wheezy): Debian's patches
- applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1,
- built in the build container only) because wheezy's patch 2.6.1
- cannot apply git-style copy diffs; the patches themselves are
- unchanged.

### php-radius

- Rebuild of Sury 1.4.0~b1-25+ubuntu22.04.1+deb.sury.org+1 for Debian
- 7 wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-raphf

- Rebuild of Sury 2.0.2-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-raphf-1

- Rebuild of Sury 1:1.1.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-rdkafka

- Rebuild of Sury 6.0.5-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-rdkafka=/usr/lib/php-
- cldn/rdkafka (private php-cldn-rdkafka). Build-env: linked with
- librt (glibc 2.13 has clock_gettime there). Build-env: C compiled
- with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and
- this code are C99). Build-env: built against the private php-cldn-
- rdkafka (instead of librdkafka-dev), linked statically with its
- symbols hidden (the system library is not used or replaced). Build-
- env: debhelper compat 9 (the newest debhelper of this release).
- Build-env (Debian 7 wheezy): Debian's patches applied with GNU patch
- 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the build
- container only) because wheezy's patch 2.6.1 cannot apply git-style
- copy diffs; the patches themselves are unchanged.

### php-redis

- Rebuild of Sury 6.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: built against the private php-cldn-lz4 (instead of
- liblz4-dev), linked statically with its symbols hidden (the system
- library is not used or replaced). Build-env: built against the
- private php-cldn-zstd (instead of libzstd-dev), linked statically
- with its symbols hidden (the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-redis-4

- Rebuild of Sury 1:4.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: built against the private php-cldn-lz4 (instead of
- liblz4-dev), linked statically with its symbols hidden (the system
- library is not used or replaced). Build-env: built against the
- private php-cldn-zstd (instead of libzstd-dev), linked statically
- with its symbols hidden (the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-redis-5

- Rebuild of Sury 1:5.3.7-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: built against the private php-cldn-lz4 (instead of
- liblz4-dev), linked statically with its symbols hidden (the system
- library is not used or replaced). Build-env: built against the
- private php-cldn-zstd (instead of libzstd-dev), linked statically
- with its symbols hidden (the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-redis-6

- Rebuild of Sury 1:6.0.2-3+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: built against the private php-cldn-lz4 (instead of
- liblz4-dev), linked statically with its symbols hidden (the system
- library is not used or replaced). Build-env: built against the
- private php-cldn-zstd (instead of libzstd-dev), linked statically
- with its symbols hidden (the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-rrd

- Rebuild of Sury 2.0.4-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-rrd-1

- Rebuild of Sury 1:1.1.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-smbclient

- Rebuild of Sury 1.1.2-4+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-sodium

- Rebuild of Sury 2.0.23-11+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-solr

- Rebuild of Sury 2.6.0++-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.
- Rebuild of Sury 2.9.1-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- release. Build-env: curl from the private php-cldn-curl for PHP 8.0
- 8.1 8.2 8.3 8.4 8.5 (as their PHP). Build-env: libxml2 from the
- private php-cldn-libxml2 for PHP 8.0 8.1 8.2 8.3 8.4 8.5 (as their
- PHP), from the system for PHP 7.4 (as theirs). Not built for PHP
- 7.4 (their PHP uses a system library older than this extension
- requires). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).
- Build-env (Debian 7 wheezy): Debian's patches applied with GNU patch
- 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the build
- container only) because wheezy's patch 2.6.1 cannot apply git-style
- copy diffs; the patches themselves are unchanged.

### php-solr-2-4

- Rebuild of Sury 1:2.4.0-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### php-sqlsrv

- Rebuild of Sury 5.12.0-3+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9.5.0 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-ssh2

- Rebuild of Sury 1.4.1-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: libssh2 from the private php-cldn-libssh2 for
- PHP 7.0 7.1 7.2 7.3 7.4 8.0 8.1 8.2 8.3 8.4 8.5 (as their PHP).
- Build-env: configured with --with-ssh2=/usr/lib/php-cldn/libssh2
- (private php-cldn-libssh2). Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-ssh2-0

- Rebuild of Sury 1:0.13-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: libssh2 from the private php-cldn-libssh2 for
- PHP 5.6 (as their PHP). Build-env: configured with --with-
- ssh2=/usr/lib/php-cldn/libssh2 (private php-cldn-libssh2). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: debhelper compat 9
- (the newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-stomp

- Rebuild of Sury 2.0.3-7+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-stomp-5

- Rebuild of Sury 1:1.0.9-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-swoole

- Rebuild of Sury 6.2.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: curl from the private php-cldn-curl for PHP 8.2
- 8.3 8.4 8.5 (as their PHP). Build-env: libpq from the private php-
- cldn-libpq for PHP 8.4 8.5 (as their PHP). Not built for PHP  8.2
- 8.3 (their PHP uses a system library older than this extension
- requires). Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC
- 9.5.0 (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-
- only GCC; build container only; the release's GCC is too old for
- this code), C++ runtime linked statically and not exported. Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-cares (instead of libc-ares-dev), linked statically
- with its symbols hidden (the system library is not used or
- replaced). Build-env: built against the private php-cldn-sqlite3
- (instead of libsqlite3-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- built against the private php-cldn-zstd (instead of libzstd-dev),
- linked statically with its symbols hidden (the system library is not
- used or replaced). Build-env: debhelper compat 9 (the newest
- debhelper of this release). Build-env (Debian 7 wheezy): Debian's
- patches applied with GNU patch 2.7.6 (Debian 10's patch_2.7.6-
- 3+deb10u1, built in the build container only) because wheezy's patch
- 2.6.1 cannot apply git-style copy diffs; the patches themselves are
- unchanged.

### php-swoole-4

- Rebuild of Sury 4.8.13-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC
- 9.5.0 (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-
- only GCC; build container only; the release's GCC is too old for
- this code), C++ runtime linked statically and not exported. Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: debhelper compat 9
- (the newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-swoole-4-3

- Rebuild of Sury 4.3.6-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC
- 9.5.0 (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-
- only GCC; build container only; the release's GCC is too old for
- this code), C++ runtime linked statically and not exported. Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: debhelper compat 9
- (the newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-swoole-4-5

- Rebuild of Sury 4.5.11-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC
- 9.5.0 (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-
- only GCC; build container only; the release's GCC is too old for
- this code), C++ runtime linked statically and not exported. Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: debhelper compat 9
- (the newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-uopz

- Rebuild of Sury 7.1.1++-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Our patch: PHP >= 8.5: zend_exception_get_default() is
- zend_ce_exception (uopz.c; the PHP 8.5 module failed to load).
- Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89;
- PHP 8.4's headers and this code are C99). Build-env: debhelper
- compat 9 (the newest debhelper of this release). Build-env (Debian 7
- wheezy): Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-uopz-6

- Rebuild of Sury 1:6.1.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-uploadprogress

- Rebuild of Sury 2.0.2++-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-uploadprogress-1

- Rebuild of Sury 1:1.1.4-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-uuid

- Rebuild of Sury 1.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-vips

- Rebuild of Sury 1.0.13-4+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: GLib from the private php-cldn-glib (as
- libvips), through the extension's RPATH. Build-env: C compiled with
- -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-vips
- (instead of libvips-dev; under /usr/lib/php-cldn/vips, used through
- the extension's RPATH; the system library is not used or replaced).
- Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-xhprof

- Rebuild of Sury 2.3.10-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-xhprof-0

- Rebuild of Sury 1:0.9.4-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-xlswriter

- Rebuild of Sury 1.5.8-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-xmlrpc

- Rebuild of Sury 3:1.0.0~rc3-11+ubuntu22.04.1+deb.sury.org+1 for
- Debian 7 wheezy (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: libxml2 from the private php-cldn-libxml2
- for PHP 8.0 8.1 8.2 8.3 8.4 8.5 (as their PHP). Build-env: C
- compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: debhelper compat 9 (the
- newest debhelper of this release). Build-env (Debian 7 wheezy):
- Debian's patches applied with GNU patch 2.7.6 (Debian 10's
- patch_2.7.6-3+deb10u1, built in the build container only) because
- wheezy's patch 2.6.1 cannot apply git-style copy diffs; the patches
- themselves are unchanged.

### php-yac

- Rebuild of Sury 2.3.1++-5+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-yac-0

- Rebuild of Sury 1:0.9.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-yaml

- Rebuild of Sury 2.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-yaml-1

- Rebuild of Sury 1:1.3.2-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-yaml-2-0

- Rebuild of Sury 1:2.0.4-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-yaml-2-2

- Rebuild of Sury 1:2.2.3-1+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### php-zmq

- Rebuild of Sury 1.1.3-32+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zeromq (instead of libzmq3-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.

### php-zstd

- Rebuild of Sury 0.11.0-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release). Build-env (Debian 7 wheezy): Debian's patches applied
- with GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in
- the build container only) because wheezy's patch 2.6.1 cannot apply
- git-style copy diffs; the patches themselves are unchanged.
- Rebuild of Sury 0.15.2-2+ubuntu22.04.1+deb.sury.org+1 for Debian 7

### tideways

- Rebuild of Sury 5.0.4-16+ubuntu22.04.1+deb.sury.org+2 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### xcache

- Rebuild of Sury 3.2.0-11+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release). Build-env (Debian 7 wheezy): Debian's patches applied with
- GNU patch 2.7.6 (Debian 10's patch_2.7.6-3+deb10u1, built in the
- build container only) because wheezy's patch 2.6.1 cannot apply git-
- style copy diffs; the patches themselves are unchanged.

### xdebug

- Rebuild of Sury 3.5.3-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### xdebug-2-5

- Rebuild of Sury 1:2.5.5-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### xdebug-2-8

- Rebuild of Sury 1:2.8.1-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### xdebug-2-9

- Rebuild of Sury 1:2.9.8-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

### xdebug-3-1

- Rebuild of Sury 1:3.1.6-1+ubuntu22.04.1+deb.sury.org+1 for Debian 7
- wheezy (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: linked with librt (glibc 2.13 has clock_gettime
- there). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release). Build-env
- (Debian 7 wheezy): Debian's patches applied with GNU patch 2.7.6
- (Debian 10's patch_2.7.6-3+deb10u1, built in the build container
- only) because wheezy's patch 2.6.1 cannot apply git-style copy
- diffs; the patches themselves are unchanged.

Tests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, FastCGI, FPM and mod_php (tests/sapitest-deb.sh), in fresh containers of this release.
