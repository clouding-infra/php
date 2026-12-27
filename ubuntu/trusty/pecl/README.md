# PECL extensions: Ubuntu 14.04 LTS (Trusty)

Built from Ondřej Surý's PECL source packages (sources/pecl/sury), every PHP version we publish, private copies (php-cldn-*) of the libraries this release lacks or has too old (build/pecl/privlibs).

Install: `apt-get install phpX.Y-<extension>` from the php-repos.clouding.io suite of this release.

| Source package | Version | PHP versions | Private libraries |
|---|---|---|---|
| libvirt-php | 0.5.8-1+ubuntu14.04.1+cldn3 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3 | php-cldn-libvirt |
| libvirt-php-5 | 1:0.5.6-1+ubuntu14.04.1+cldn2 | 5.6 | php-cldn-libvirt |
| php-amqp | 2.2.0-1+ubuntu14.04.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-rabbitmq |
| php-amqp-1 | 1.11.0-1+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 | php-cldn-rabbitmq |
| php-apcu | 5.1.22+4.0.11-2+ubuntu14.04.1+cldn1<br>5.1.28-2+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-apcu-bc | 1.0.5-24+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-ast | 1.1.3-2+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ast-1-0 | 1.0.16-5+ubuntu14.04.1+cldn1 | 7.0, 7.1 | - |
| php-decimal | 1.5.0-5+ubuntu14.04.1+cldn1<br>1.5.3-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-dio | 0.3.0-2+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-dio-2 | 0.2.2-1+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-ds | 1.6.0-2+ubuntu14.04.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ds-1 | 1.3.0-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3 | - |
| php-excimer | 1.2.6-1+ubuntu14.04.1+cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-gearman | 2.1.4-4+ubuntu14.04.1+cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-gearman-1 | 1.1.2-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-gearman-2 | 2.1.3-2+ubuntu14.04.1+cldn1 | 7.0 | - |
| php-geoip | 1.1.1+repack1-7+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-gmagick | 2.0.6~rc1++-6+ubuntu14.04.1+cldn1<br>2.0.6~rc1++-7+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-graphicsmagick |
| php-gmagick-1 | 1.1.7~rc3-2+ubuntu14.04.1+cldn1 | 5.6 | php-cldn-graphicsmagick |
| php-gnupg | 1.5.4-2+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-igbinary | 3.2.16-6+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-igbinary-2 | 2.0.8-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-imagick | 3.8.1-1+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-imagemagick |
| php-imap | 1.0.3-2+ubuntu14.04.1+cldn1 | 8.4, 8.5 | - |
| php-inotify | 3.0.1-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-inotify-0 | 0.1.6-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-lua | 2.0.7++-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-lua-1 | 1.1.0-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-lz4 | 0.6.0-1+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-lz4 |
| php-mailparse | 3.1.9-2+ubuntu14.04.1+cldn1 | 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-mailparse-2 | 2.1.7~dev20160128-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-mailparse-3 | 3.1.3-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2 | - |
| php-maxminddb | 1.13.1-2+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-maxminddb |
| php-mcrypt | 1.0.9-2+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-memcache | 8.2-7+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-memcache-3 | 3.0.9~20170802.e702b5f9+-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-memcache-4 | 4.0.5.2-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-memcached | 3.4.0-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-memcached |
| php-memcached-2 | 2.2.0-1+ubuntu14.04.1+cldn1 | 5.6 | php-cldn-memcached |
| php-mongo | 1.6.16+reimport-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-mongodb | 2.5.3-1+ubuntu14.04.1+cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-zstd |
| php-mongodb-1-11 | 1.11.1-7+ubuntu14.04.1+cldn1 | 7.1 | php-cldn-zstd |
| php-mongodb-1-16 | 1.16.2-6+ubuntu14.04.1+cldn1 | 7.2, 7.3 | php-cldn-zstd |
| php-mongodb-1-20 | 1.20.1-5+ubuntu14.04.1+cldn1 | 7.4, 8.0 | php-cldn-zstd |
| php-mongodb-1-7 | 1.7.5-5+ubuntu14.04.1+cldn1 | 5.6 | php-cldn-zstd |
| php-mongodb-1-9 | 1.9.2-6+ubuntu14.04.1+cldn1 | 7.0 | php-cldn-zstd |
| php-msgpack | 3.0.0-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-msgpack-5 | 0.5.7-2+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-mysqlnd-ms | 1.6.0+svn333622-19+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-oauth | 2.0.10-2+ubuntu14.04.1+cldn1<br>2.0.9-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-oauth-1 | 1.2.3-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-openswoole | 25.2.0-6+ubuntu14.04.1+cldn2 | 8.2, 8.3, 8.4 | php-cldn-cares, php-cldn-curl, php-cldn-libpq |
| php-opentelemetry | 1.1.3-1+ubuntu14.04.1+cldn1<br>1.2.1-2+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-pcov | 1.0.12-2+ubuntu14.04.1+cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-pecl-http | 4.3.1-1+ubuntu14.04.1+cldn1 | 8.4, 8.5 | php-cldn-curl, php-cldn-icu |
| php-pecl-http-2 | 2.6.0-1+ubuntu14.04.1+cldn1 | 5.6 | php-cldn-idn2 |
| php-pecl-http-3 | 3.2.4-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 | php-cldn-idn2 |
| php-phalcon | 5.9.3-1+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4 | - |
| php-phalcon3 | 3.4.5-8+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 | - |
| php-phalcon4 | 4.1.3-2+ubuntu14.04.1+cldn2 | 7.2, 7.3, 7.4 | - |
| php-phalcon5 | 5.1.2-1+ubuntu14.04.1+cldn2<br>5.20.3-1+ubuntu14.04.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3 | - |
| php-pq | 2.2.3-7+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-libpq |
| php-propro | 2.1.0++-3+ubuntu14.04.1+cldn1<br>2.1.0++-1+ubuntu14.04.1+cldn2 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2 | - |
| php-propro-1 | 1.0.2-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-protobuf | 3.23.2-1+ubuntu14.04.1+cldn1<br>4.33.2-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-protobuf-5 | 3.12.4-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-protobuf-8 | 3.25.8-1+ubuntu14.04.1+cldn1 | 8.0 | - |
| php-ps | 1.4.4++-5+ubuntu14.04.1+cldn3 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ps-1-3 | 1:1.3.7-1+ubuntu14.04.1+cldn2 | 5.6 | - |
| php-pspell | 1.0.1-4+ubuntu14.04.1+cldn1 | 8.4, 8.5 | - |
| php-psr | 1.2.0-10+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-radius | 1.4.0~b1-25+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 | - |
| php-raphf | 2.0.2-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-raphf-1 | 1.1.2-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-rdkafka | 6.0.5-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-rdkafka |
| php-redis | 6.3.0-2+ubuntu14.04.1+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-lz4, php-cldn-zstd |
| php-redis-4 | 4.3.0-2+ubuntu14.04.1+cldn1 | 5.6 | php-cldn-lz4, php-cldn-zstd |
| php-redis-5 | 5.3.7-2+ubuntu14.04.1+cldn1 | 7.0, 7.1 | php-cldn-lz4, php-cldn-zstd |
| php-redis-6 | 6.0.2-3+ubuntu14.04.1+cldn1 | 7.2, 7.3 | php-cldn-lz4, php-cldn-zstd |
| php-rrd | 2.0.4-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-rrd-1 | 1.1.3-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-smbclient | 1.1.2-4+ubuntu14.04.1+cldn2 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-sodium | 2.0.23-11+ubuntu14.04.1+cldn1 | 7.0, 7.1 | - |
| php-solr | 2.6.0++-1+ubuntu14.04.1+cldn1<br>2.9.1-1+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 8.4, 8.5 | php-cldn-curl, php-cldn-libxml2 |
| php-solr-2-4 | 2.4.0-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-sqlsrv | 5.12.0-3+ubuntu14.04.1+cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-ssh2 | 1.4.1-5+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-libssh2 |
| php-ssh2-0 | 0.13-1+ubuntu14.04.1+cldn1 | 5.6 | php-cldn-libssh2 |
| php-stomp | 2.0.3-7+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-stomp-5 | 1.0.9-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-swoole | 6.2.3-1+ubuntu14.04.1+cldn1 | 8.2, 8.3, 8.4, 8.5 | php-cldn-cares, php-cldn-curl, php-cldn-libpq, php-cldn-zstd |
| php-swoole-4 | 4.8.13-1+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4 | - |
| php-swoole-4-3 | 4.3.6-1+ubuntu14.04.1+cldn1 | 7.0 | - |
| php-swoole-4-5 | 4.5.11-1+ubuntu14.04.1+cldn1 | 7.1 | - |
| php-swoole-5 | 5.1.8-1+ubuntu14.04.1+cldn1 | 8.0 | php-cldn-cares |
| php-swoole-6-1 | 6.1.10-1+ubuntu14.04.1+cldn1 | 8.1 | php-cldn-cares, php-cldn-zstd |
| php-uopz | 7.1.1++-5+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-uopz-6 | 6.1.2-1+ubuntu14.04.1+cldn1 | 7.1, 7.2, 7.3, 7.4 | - |
| php-uploadprogress | 2.0.2++-5+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-uploadprogress-1 | 1.1.4-2+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1 | - |
| php-uuid | 1.3.0-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-vips | 1.0.13-4+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-vips |
| php-xhprof | 2.3.10-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-xhprof-0 | 0.9.4-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-xlswriter | 1.5.8-2+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-xmlrpc | 1.0.0~rc3-11+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-libxml2 |
| php-yac | 2.3.1++-5+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-yac-0 | 0.9.2-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-yaml | 2.3.0-2+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-yaml-1 | 1.3.2-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| php-yaml-2-0 | 2.0.4-1+ubuntu14.04.1+cldn1 | 7.0 | - |
| php-yaml-2-2 | 2.2.3-1+ubuntu14.04.1+cldn1 | 7.1, 7.2, 7.3, 7.4 | - |
| php-zmq | 1.1.3-32+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| php-zstd | 0.11.0-2+ubuntu14.04.1+cldn1<br>0.15.2-2+ubuntu14.04.1+cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | php-cldn-zstd |
| tideways | 5.0.4-16+ubuntu14.04.1+cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2 | - |
| xcache | 3.2.0-11+ubuntu14.04.1+cldn2 | 5.6 | - |
| xdebug | 3.5.3-1+ubuntu14.04.1+cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 | - |
| xdebug-2-5 | 2.5.5-1+ubuntu14.04.1+cldn1 | 5.6 | - |
| xdebug-2-8 | 2.8.1-1+ubuntu14.04.1+cldn1 | 7.0 | - |
| xdebug-2-9 | 2.9.8-1+ubuntu14.04.1+cldn1 | 7.1 | - |
| xdebug-3-1 | 3.1.6-1+ubuntu14.04.1+cldn1 | 7.2, 7.3, 7.4 | - |

## Our changes per source package

### libvirt-php

- Rebuild of Sury 0.5.8-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-libvirt (instead of libvirt-dev; under
- /usr/lib/php-cldn/libvirt, used through the extension's RPATH; the
- system library is not used or replaced). Build-env: debhelper compat
- 9 (the newest debhelper of this release).

### libvirt-php-5

- Rebuild of Sury 1:0.5.6-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-libvirt (instead of libvirt-dev; under
- /usr/lib/php-cldn/libvirt, used through the extension's RPATH; the
- system library is not used or replaced). Build-env: debhelper compat
- 9 (the newest debhelper of this release).

### php-amqp

- Rebuild of Sury 2.2.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-librabbitmq-
- dir=/usr/lib/php-cldn/rabbitmq (private php-cldn-rabbitmq). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-rabbitmq (instead of librabbitmq-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-amqp-1

- Rebuild of Sury 1:1.11.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-librabbitmq-
- dir=/usr/lib/php-cldn/rabbitmq (private php-cldn-rabbitmq). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-rabbitmq (instead of librabbitmq-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-apcu

- Rebuild of Sury 5.1.22+4.0.11-2+ubuntu22.04.1+deb.sury.org+1 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: debhelper compat 9 (the newest debhelper of
- this release).
- Rebuild of Sury 5.1.28-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-apcu-bc

- Rebuild of Sury 1.0.5-24+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ast

- Rebuild of Sury 1.1.3-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ast-1-0

- Rebuild of Sury 1.0.16-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-decimal

- Rebuild of Sury 1.5.0-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).
- Rebuild of Sury 1.5.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu

### php-dio

- Rebuild of Sury 0.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-dio-2

- Rebuild of Sury 0.2.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ds

- Rebuild of Sury 1.6.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ds-1

- Rebuild of Sury 1:1.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-excimer

- Rebuild of Sury 1.2.6-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-gearman

- Rebuild of Sury 2.1.4-4+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-gearman-1

- Rebuild of Sury 1:1.1.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-gearman-2

- Rebuild of Sury 2.1.3-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-geoip

- Rebuild of Sury 1.1.1+repack1-7+ubuntu22.04.1+deb.sury.org+1 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-gmagick

- Rebuild of Sury 2.0.6~rc1++-6+ubuntu22.04.1+deb.sury.org+1 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: configured with --with-
- gmagick=/usr/lib/php-cldn/graphicsmagick (private php-cldn-
- graphicsmagick). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: built against the private php-cldn-graphicsmagick (instead of
- libgraphicsmagick1-dev; under /usr/lib/php-cldn/graphicsmagick, used
- through the extension's RPATH; the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).
- Rebuild of Sury 2.0.6~rc1++-7+ubuntu22.04.1+deb.sury.org+1 for

### php-gmagick-1

- Rebuild of Sury 1:1.1.7~rc3-2+ubuntu22.04.1+deb.sury.org+1 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: configured with --with-
- gmagick=/usr/lib/php-cldn/graphicsmagick (private php-cldn-
- graphicsmagick). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: built against the private php-cldn-graphicsmagick (instead of
- libgraphicsmagick1-dev; under /usr/lib/php-cldn/graphicsmagick, used
- through the extension's RPATH; the system library is not used or
- replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-gnupg

- Rebuild of Sury 1.5.4-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-igbinary

- Rebuild of Sury 3.2.16-6+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-igbinary-2

- Rebuild of Sury 1:2.0.8-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-imagick

- Rebuild of Sury 3.8.1-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: ImageMagick from the private php-cldn-
- imagemagick (Debian 12's security-maintained ImageMagick 6.9.11.60
- under /usr/lib/php-cldn/imagemagick, used through the extension's
- RPATH; the system ImageMagick is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release).

### php-imap

- Rebuild of Sury 3:1.0.3-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (the C99 code fails
- under GCC 4.7/4.8's default gnu89). Build-env: debhelper compat 9
- (the newest debhelper of this release).

### php-inotify

- Rebuild of Sury 3.0.1-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-inotify-0

- Rebuild of Sury 1:0.1.6-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-lua

- Rebuild of Sury 2.0.7++-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-lua-1

- Rebuild of Sury 1:1.1.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-lz4

- Rebuild of Sury 0.6.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-lz4-
- includedir=/usr/lib/php-cldn/lz4 (private php-cldn-lz4). Build-env:
- C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: built against the private
- php-cldn-lz4 (instead of liblz4-dev), linked statically with its
- symbols hidden (the system library is not used or replaced). Build-
- env: debhelper compat 9 (the newest debhelper of this release).

### php-mailparse

- Rebuild of Sury 3.1.9-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-mailparse-2

- Rebuild of Sury 1:2.1.7~dev20160128-1+ubuntu22.04.1+deb.sury.org+1
- for Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP
- versions of this release. Build-env: debhelper compat 9 (the newest
- debhelper of this release).

### php-mailparse-3

- Rebuild of Sury 1:3.1.3-1+ubuntu22.04.1+deb.sury.org+3 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-maxminddb

- Rebuild of Sury 1.13.1-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-maxminddb (instead of libmaxminddb-
- dev), linked statically with its symbols hidden (the system library
- is not used or replaced). Build-env: debhelper compat 9 (the newest
- debhelper of this release).

### php-mcrypt

- Rebuild of Sury 3:1.0.9-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-memcache

- Rebuild of Sury 8.2-7+ubuntu22.04.1+deb.sury.org+1 for Ubuntu 14.04
- trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-memcache-3

- Rebuild of Sury 1:3.0.9~20170802.e702b5f9+-
- 1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu 14.04 trusty (php-
- repos.clouding.io), for the PHP versions of this release. Build-env:
- debhelper compat 9 (the newest debhelper of this release).

### php-memcache-4

- Rebuild of Sury 1:4.0.5.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-memcached

- Rebuild of Sury 3.4.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-libmemcached-
- dir=/usr/lib/php-cldn/memcached (private php-cldn-memcached). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-memcached (instead of libmemcached-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-memcached-2

- Rebuild of Sury 1:2.2.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-libmemcached-
- dir=/usr/lib/php-cldn/memcached (private php-cldn-memcached). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: built against the
- private php-cldn-memcached (instead of libmemcached-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongo

- Rebuild of Sury 1.6.16+reimport-1+ubuntu22.04.1+deb.sury.org+2 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongodb

- Rebuild of Sury 2.5.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongodb-1-11

- Rebuild of Sury 1:1.11.1-7+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongodb-1-16

- Rebuild of Sury 1.16.2-6+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongodb-1-20

- Rebuild of Sury 1.20.1-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongodb-1-7

- Rebuild of Sury 1:1.7.5-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-mongodb-1-9

- Rebuild of Sury 1:1.9.2-6+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-msgpack

- Rebuild of Sury 1:3.0.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-msgpack-5

- Rebuild of Sury 1:0.5.7-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-mysqlnd-ms

- Rebuild of Sury 1.6.0+svn333622-19+ubuntu22.04.1+deb.sury.org+1 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).

### php-oauth

- Rebuild of Sury 2.0.10-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).
- Rebuild of Sury 2.0.9-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- release. Our patch: php_mt_rand_range() fallback for PHP 7.0
- (provider.c; the PHP 7.0 module failed to load). Build-env: C
- compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: debhelper compat 9 (the
- newest debhelper of this release).

### php-oauth-1

- Rebuild of Sury 1:1.2.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-openswoole

- Rebuild of Sury 25.2.0-6+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: curl from the private php-cldn-curl for PHP 8.4
- (as their PHP), from the system for PHP 8.2 8.3 (as theirs). Build-
- env: libpq from the private php-cldn-libpq for PHP 8.4 (as their
- PHP), from the system for PHP 8.2 8.3 (as theirs). Build-env:
- configured with --with-postgres=/usr/lib/php-cldn/libpq (private
- php-cldn-libpq). Build-env: compiled with GCC 9 (Ubuntu Toolchain
- test builds PPA, or on Debian 7 our build-only GCC; build container
- only; the release's GCC is too old for this code), C++ runtime
- linked statically and not exported. Build-env: C compiled with -
- std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-cares
- (instead of libc-ares-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release).

### php-opentelemetry

- Rebuild of Sury 1.1.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (the C99 code fails
- under GCC 4.7/4.8's default gnu89). Build-env: debhelper compat 9
- (the newest debhelper of this release).
- Rebuild of Sury 1.2.1-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu

### php-pcov

- Rebuild of Sury 1.0.12-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (the C99 code fails
- under GCC 4.7/4.8's default gnu89). Build-env: debhelper compat 9
- (the newest debhelper of this release).

### php-pecl-http

- Rebuild of Sury 4.3.1-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: curl from the private php-cldn-curl for PHP 8.4
- 8.5 (as their PHP). Build-env: icu from the private php-cldn-icu for
- PHP 8.4 8.5 (as their PHP), from the system for PHP 8.0 8.1 8.2 8.3
- (as theirs). Not built for PHP  8.0 8.1 8.2 8.3 (their PHP uses a
- system library older than this extension requires). Build-env:
- configured with --with-http-libcurl-dir=/tmp/cldn-curlroot (curl per
- PHP version, as its PHP: private php-cldn-curl or the system curl).
- Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89;
- PHP 8.4's headers and this code are C99). Build-env: debhelper
- compat 9 (the newest debhelper of this release).

### php-pecl-http-2

- Rebuild of Sury 1:2.6.0-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-idn2 (instead of libidn2-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-pecl-http-3

- Rebuild of Sury 1:3.2.4-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-idn2 (instead of libidn2-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).

### php-phalcon

- Rebuild of Sury 5.9.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: build-depends on libtool instead of libtool-bin
- (no libtool-bin in this release; the libtool program is in its
- libtool package). Build-env: debhelper compat 9 (the newest
- debhelper of this release).

### php-phalcon3

- Rebuild of Sury 3.4.5-8+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-phalcon4

- Rebuild of Sury 4.1.3-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-phalcon5

- Rebuild of Sury 5.1.2-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: build-depends on libtool instead of libtool-bin
- (no libtool-bin in this release; the libtool program is in its
- libtool package). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).
- Rebuild of Sury 5.20.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-pq

- Rebuild of Sury 2.2.3-7+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: libpq from the private php-cldn-libpq for PHP
- 8.4 8.5 (as their PHP), from the system for PHP 7.0 7.1 7.2 7.3 7.4
- 8.0 8.1 8.2 8.3 (as theirs). Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-propro

- Rebuild of Sury 2.1.0++-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Our patch: PHP >= 8.1: convert_to_explicit_type_ex() as PHP
- 8.0 had it (php_propro_api.c; the PHP 8.1/8.2 modules failed to
- load). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to
- gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release).
- Rebuild of Sury 2.1.0++-3+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-propro-1

- Rebuild of Sury 1:1.0.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-protobuf

- Rebuild of Sury 3.23.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release).
- Rebuild of Sury 4.33.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu

### php-protobuf-5

- Rebuild of Sury 1:3.12.4-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-protobuf-8

- Rebuild of Sury 1:3.25.8-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9 (Ubuntu Toolchain test
- builds PPA, or on Debian 7 our build-only GCC; build container only;
- the release's GCC is too old for this code), C++ runtime linked
- statically and not exported. Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ps

- Rebuild of Sury 1.4.4++-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ps-1-3

- Rebuild of Sury 1:1.3.7-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-pspell

- Rebuild of Sury 3:1.0.1-4+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-psr

- Rebuild of Sury 1.2.0-10+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Also built for PHP 7.2 (Sury: 7.3 and later), for php7.2-
- phalcon4, which needs it. Our patch: PHP < 7.3:
- zend_register_class_alias_ex() without the persistent argument
- (psr_private.h; built for PHP 7.2). Build-env: C compiled with -
- std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: debhelper compat 9 (the newest debhelper
- of this release).

### php-radius

- Rebuild of Sury 1.4.0~b1-25+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-raphf

- Rebuild of Sury 2.0.2-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-raphf-1

- Rebuild of Sury 1:1.1.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-rdkafka

- Rebuild of Sury 6.0.5-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-rdkafka=/usr/lib/php-
- cldn/rdkafka (private php-cldn-rdkafka). Build-env: C compiled with
- -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-rdkafka
- (instead of librdkafka-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- debhelper compat 9 (the newest debhelper of this release).

### php-redis

- Rebuild of Sury 6.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9 (Ubuntu Toolchain test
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
- this release).

### php-redis-4

- Rebuild of Sury 1:4.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9 (Ubuntu Toolchain test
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
- this release).

### php-redis-5

- Rebuild of Sury 1:5.3.7-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9 (Ubuntu Toolchain test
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
- this release).

### php-redis-6

- Rebuild of Sury 1:6.0.2-3+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: compiled with GCC 9 (Ubuntu Toolchain test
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
- this release).

### php-rrd

- Rebuild of Sury 2.0.4-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-rrd-1

- Rebuild of Sury 1:1.1.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-smbclient

- Rebuild of Sury 1.1.2-4+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-sodium

- Rebuild of Sury 2.0.23-11+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-solr

- Rebuild of Sury 2.6.0++-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release).
- Rebuild of Sury 2.9.1-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- release. Build-env: curl from the private php-cldn-curl for PHP 8.4
- 8.5 (as their PHP). Build-env: libxml2 from the private php-cldn-
- libxml2 for PHP 8.4 8.5 (as their PHP), from the system for PHP 7.4
- 8.0 8.1 8.2 8.3 (as theirs). Not built for PHP  7.4 8.0 8.1 8.2 8.3
- (their PHP uses a system library older than this extension
- requires). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).

### php-solr-2-4

- Rebuild of Sury 1:2.4.0-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env:
- debhelper compat 9 (the newest debhelper of this release).

### php-sqlsrv

- Rebuild of Sury 5.12.0-3+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ssh2

- Rebuild of Sury 1.4.1-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: libssh2 from the private php-cldn-libssh2 for
- PHP 7.0 7.1 7.2 7.3 7.4 8.0 8.1 8.2 8.3 8.4 8.5 (as their PHP).
- Build-env: configured with --with-ssh2=/usr/lib/php-cldn/libssh2
- (private php-cldn-libssh2). Build-env: C compiled with -std=gnu99
- (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this code are
- C99). Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-ssh2-0

- Rebuild of Sury 1:0.13-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: libssh2 from the private php-cldn-libssh2 for
- PHP 5.6 (as their PHP). Build-env: configured with --with-
- ssh2=/usr/lib/php-cldn/libssh2 (private php-cldn-libssh2). Build-
- env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP
- 8.4's headers and this code are C99). Build-env: debhelper compat 9
- (the newest debhelper of this release).

### php-stomp

- Rebuild of Sury 2.0.3-7+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-stomp-5

- Rebuild of Sury 1:1.0.9-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-swoole

- Rebuild of Sury 6.2.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: curl from the private php-cldn-curl for PHP 8.4
- 8.5 (as their PHP), from the system for PHP 8.2 8.3 (as theirs).
- Build-env: libpq from the private php-cldn-libpq for PHP 8.4 8.5 (as
- their PHP), from the system for PHP 8.2 8.3 (as theirs). Build-env:
- configured with --with-postgres=/usr/lib/php-cldn/libpq (private
- php-cldn-libpq). Build-env: compiled with GCC 9 (Ubuntu Toolchain
- test builds PPA, or on Debian 7 our build-only GCC; build container
- only; the release's GCC is too old for this code), C++ runtime
- linked statically and not exported. Build-env: C compiled with -
- std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's headers and this
- code are C99). Build-env: built against the private php-cldn-cares
- (instead of libc-ares-dev), linked statically with its symbols
- hidden (the system library is not used or replaced). Build-env:
- built against the private php-cldn-zstd (instead of libzstd-dev),
- linked statically with its symbols hidden (the system library is not
- used or replaced). Build-env: debhelper compat 9 (the newest
- debhelper of this release).

### php-swoole-4

- Rebuild of Sury 4.8.13-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC 9
- (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-only
- GCC; build container only; the release's GCC is too old for this
- code), C++ runtime linked statically and not exported. Build-env: C
- compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: debhelper compat 9 (the
- newest debhelper of this release).

### php-swoole-4-3

- Rebuild of Sury 4.3.6-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-swoole-4-5

- Rebuild of Sury 4.5.11-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-swoole-5

- Rebuild of Sury 1:5.1.8-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC 9
- (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-only
- GCC; build container only; the release's GCC is too old for this
- code), C++ runtime linked statically and not exported. Build-env: C
- compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: built against the private
- php-cldn-cares (instead of libc-ares-dev), linked statically with
- its symbols hidden (the system library is not used or replaced).
- Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-swoole-6-1

- Rebuild of Sury 6.1.10-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: configured with --with-postgres=/usr/lib/php-
- cldn/libpq (private php-cldn-libpq). Build-env: compiled with GCC 9
- (Ubuntu Toolchain test builds PPA, or on Debian 7 our build-only
- GCC; build container only; the release's GCC is too old for this
- code), C++ runtime linked statically and not exported. Build-env: C
- compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89; PHP 8.4's
- headers and this code are C99). Build-env: built against the private
- php-cldn-cares (instead of libc-ares-dev), linked statically with
- its symbols hidden (the system library is not used or replaced).
- Build-env: built against the private php-cldn-zstd (instead of
- libzstd-dev), linked statically with its symbols hidden (the system
- library is not used or replaced). Build-env: debhelper compat 9 (the
- newest debhelper of this release).

### php-uopz

- Rebuild of Sury 7.1.1++-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Our patch: PHP >= 8.5: zend_exception_get_default() is
- zend_ce_exception (uopz.c; the PHP 8.5 module failed to load).
- Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default to gnu89;
- PHP 8.4's headers and this code are C99). Build-env: debhelper
- compat 9 (the newest debhelper of this release).

### php-uopz-6

- Rebuild of Sury 1:6.1.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-uploadprogress

- Rebuild of Sury 2.0.2++-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-uploadprogress-1

- Rebuild of Sury 1:1.1.4-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-uuid

- Rebuild of Sury 1.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-vips

- Rebuild of Sury 1.0.13-4+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-vips (instead of libvips-dev; under
- /usr/lib/php-cldn/vips, used through the extension's RPATH; the
- system library is not used or replaced). Build-env: debhelper compat
- 9 (the newest debhelper of this release).

### php-xhprof

- Rebuild of Sury 2.3.10-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-xhprof-0

- Rebuild of Sury 1:0.9.4-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-xlswriter

- Rebuild of Sury 1.5.8-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-xmlrpc

- Rebuild of Sury 3:1.0.0~rc3-11+ubuntu22.04.1+deb.sury.org+1 for
- Ubuntu 14.04 trusty (php-repos.clouding.io), for the PHP versions of
- this release. Build-env: libxml2 from the private php-cldn-libxml2
- for PHP 8.4 8.5 (as their PHP), from the system for PHP 8.0 8.1 8.2
- 8.3 (as theirs). Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8
- default to gnu89; PHP 8.4's headers and this code are C99). Build-
- env: debhelper compat 9 (the newest debhelper of this release).

### php-yac

- Rebuild of Sury 2.3.1++-5+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-yac-0

- Rebuild of Sury 1:0.9.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-yaml

- Rebuild of Sury 2.3.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-yaml-1

- Rebuild of Sury 1:1.3.2-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-yaml-2-0

- Rebuild of Sury 1:2.0.4-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-yaml-2-2

- Rebuild of Sury 1:2.2.3-1+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-zmq

- Rebuild of Sury 1.1.3-32+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### php-zstd

- Rebuild of Sury 0.11.0-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: C compiled with -std=gnu99 (GCC 4.7/4.8 default
- to gnu89; PHP 8.4's headers and this code are C99). Build-env: built
- against the private php-cldn-zstd (instead of libzstd-dev), linked
- statically with its symbols hidden (the system library is not used
- or replaced). Build-env: debhelper compat 9 (the newest debhelper of
- this release).
- Rebuild of Sury 0.15.2-2+ubuntu22.04.1+deb.sury.org+1 for Ubuntu

### tideways

- Rebuild of Sury 5.0.4-16+ubuntu22.04.1+deb.sury.org+2 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### xcache

- Rebuild of Sury 3.2.0-11+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### xdebug

- Rebuild of Sury 3.5.3-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### xdebug-2-5

- Rebuild of Sury 1:2.5.5-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### xdebug-2-8

- Rebuild of Sury 1:2.8.1-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### xdebug-2-9

- Rebuild of Sury 1:2.9.8-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

### xdebug-3-1

- Rebuild of Sury 1:3.1.6-1+ubuntu22.04.1+deb.sury.org+1 for Ubuntu
- 14.04 trusty (php-repos.clouding.io), for the PHP versions of this
- release. Build-env: debhelper compat 9 (the newest debhelper of this
- release).

Tests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, FastCGI, FPM and mod_php (tests/sapitest-deb.sh), in fresh containers of this release.

## N21 packaging

| Component | Source package | Published version |
| --- | --- | --- |
| `php5.6` | [`libvirt-php-5`](php5.6/libvirt-php-5/) | `1:0.5.6-1+ubuntu14.04.1+cldn2` |
| `php5.6` | [`php-ps-1-3`](php5.6/php-ps-1-3/) | `1:1.3.7-1+ubuntu14.04.1+cldn2` |
| `php5.6` | [`php-smbclient`](php5.6/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php5.6` | [`xcache`](php5.6/xcache/) | `3.2.0-11+ubuntu14.04.1+cldn2` |
| `php7.0` | [`libvirt-php`](php7.0/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php7.0` | [`php-ps`](php7.0/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php7.0` | [`php-smbclient`](php7.0/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php7.1` | [`libvirt-php`](php7.1/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php7.1` | [`php-ps`](php7.1/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php7.1` | [`php-smbclient`](php7.1/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php7.2` | [`libvirt-php`](php7.2/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php7.2` | [`php-phalcon4`](php7.2/php-phalcon4/) | `4.1.3-2+ubuntu14.04.1+cldn2` |
| `php7.2` | [`php-ps`](php7.2/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php7.2` | [`php-smbclient`](php7.2/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php7.3` | [`libvirt-php`](php7.3/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php7.3` | [`php-phalcon4`](php7.3/php-phalcon4/) | `4.1.3-2+ubuntu14.04.1+cldn2` |
| `php7.3` | [`php-ps`](php7.3/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php7.3` | [`php-smbclient`](php7.3/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php7.4` | [`libvirt-php`](php7.4/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php7.4` | [`php-phalcon4`](php7.4/php-phalcon4/) | `4.1.3-2+ubuntu14.04.1+cldn2` |
| `php7.4` | [`php-phalcon5`](php7.4/php-phalcon5/) | `5.1.2-1+ubuntu14.04.1+cldn2` |
| `php7.4` | [`php-ps`](php7.4/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php7.4` | [`php-smbclient`](php7.4/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php8.0` | [`libvirt-php`](php8.0/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php8.0` | [`php-propro`](php8.0/php-propro/) | `2.1.0++-1+ubuntu14.04.1+cldn2` |
| `php8.0` | [`php-ps`](php8.0/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php8.0` | [`php-smbclient`](php8.0/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php8.1` | [`libvirt-php`](php8.1/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php8.1` | [`php-propro`](php8.1/php-propro/) | `2.1.0++-1+ubuntu14.04.1+cldn2` |
| `php8.1` | [`php-ps`](php8.1/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php8.1` | [`php-smbclient`](php8.1/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php8.2` | [`libvirt-php`](php8.2/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php8.2` | [`php-openswoole`](php8.2/php-openswoole/) | `25.2.0-6+ubuntu14.04.1+cldn2` |
| `php8.2` | [`php-propro`](php8.2/php-propro/) | `2.1.0++-1+ubuntu14.04.1+cldn2` |
| `php8.2` | [`php-ps`](php8.2/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php8.2` | [`php-smbclient`](php8.2/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php8.3` | [`libvirt-php`](php8.3/libvirt-php/) | `0.5.8-1+ubuntu14.04.1+cldn3` |
| `php8.3` | [`php-openswoole`](php8.3/php-openswoole/) | `25.2.0-6+ubuntu14.04.1+cldn2` |
| `php8.3` | [`php-ps`](php8.3/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php8.3` | [`php-smbclient`](php8.3/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php8.4` | [`php-openswoole`](php8.4/php-openswoole/) | `25.2.0-6+ubuntu14.04.1+cldn2` |
| `php8.4` | [`php-ps`](php8.4/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php8.4` | [`php-smbclient`](php8.4/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
| `php8.5` | [`php-ps`](php8.5/php-ps/) | `1.4.4++-5+ubuntu14.04.1+cldn3` |
| `php8.5` | [`php-smbclient`](php8.5/php-smbclient/) | `1.1.2-4+ubuntu14.04.1+cldn2` |
