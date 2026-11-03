# PECL extensions: Fedora 45

Rebuilt from Remi Collet's PECL source RPMs (sources/rpm/remi-pecl, the version Remi builds for each PHP collection), for every PHP version we publish; private copies (php-cldn-*, and on EL6 the per-collection phpXY-remi-* libraries) of the libraries this release lacks or has too old.

Install: `yum`/`dnf install phpXY-php-pecl-<extension>` from the php-repos.clouding.io repository of this release.

| Package | Version-release | PHP versions |
|---|---|---|
| php-ast | 1.0.14-2.1.fc45.cldn1<br>1.1.3-5.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-libvirt | 0.5.6-1.1.fc45.cldn1<br>0.5.8-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-lz4 | 0.6.0-1.1.fc45.cldn1<br>0.7.0-1.1.fc45.cldn1<br>0.8.0-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-amqp | 1.10.2-3.1.fc45.cldn1<br>2.2.0-3.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-apcu | 4.0.11-2.1.fc45.cldn1<br>5.1.28-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-apcu-bc | 1.0.5-6.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-apfd | 1.0.3-7.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-decimal | 1.5.0-3.1.fc45.cldn1<br>1.5.3-1.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-dio | 0.2.2-1.1.fc45.cldn1.5.6<br>0.2.2-1.1.fc45.cldn1.7.0<br>0.2.2-1.1.fc45.cldn1.7.1<br>0.2.2-1.1.fc45.cldn1.7.2<br>0.2.2-1.1.fc45.cldn1.7.3<br>0.2.2-1.1.fc45.cldn1.7.4<br>0.3.0-5.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-ds | 1.3.0-6.1.fc45.cldn1<br>1.4.0-3.1.fc45.cldn1<br>1.6.0-4.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-excimer | 1.2.7-1.1.fc45.cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-gearman | 1.1.2-8.1.fc45.cldn1.5.6<br>2.1.3-1.1.fc45.cldn1.7.0<br>2.1.4-2.1.fc45.cldn1.7.1<br>2.2.1-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-geoip | 1.1.1-18.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-gmagick | 1.1.7-0.7.RC3.1.fc45.cldn1<br>2.0.6~RC1-14.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-gnupg | 1.5.4-1.1.fc45.cldn1.5.6<br>1.5.4-1.1.fc45.cldn1.7.0<br>1.5.4-1.1.fc45.cldn1.7.1<br>1.5.4-1.1.fc45.cldn1.7.2<br>1.5.4-1.1.fc45.cldn1.7.3<br>1.5.4-1.1.fc45.cldn1.7.4<br>1.5.4-1.1.fc45.cldn1.8.0<br>1.5.4-1.1.fc45.cldn1.8.1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-http | 2.6.0-2.1.fc45.cldn1<br>3.3.0-4.1.fc45.cldn1<br>4.3.1-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-igbinary | 2.0.8-1.1.fc45.cldn1.5.6<br>3.2.16-8.1.fc45.cldn1.7.0<br>3.2.16-8.1.fc45.cldn1.7.1<br>3.2.16-8.1.fc45.cldn1.7.2<br>3.2.16-8.1.fc45.cldn1.7.3<br>3.2.16-8.1.fc45.cldn1.7.4<br>3.2.16-8.1.fc45.cldn1.8.0<br>3.2.16-8.1.fc45.cldn1.8.1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-imagick | 3.8.1-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-inotify | 0.1.6-6.1.fc45.cldn1<br>3.0.1-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-json-post | 1.1.0-6.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-jsonc | 1.3.10-3.1.fc45.cldn1 | 5.6 |
| php-pecl-libsodium | 1.0.7-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2 |
| php-pecl-libsodium2 | 2.0.23-1.1.fc45.cldn1 | 7.0, 7.1 |
| php-pecl-lua | 2.0.7-1.1.fc45.cldn1.7.0<br>2.0.7-1.1.fc45.cldn1.7.1<br>2.0.7-1.1.fc45.cldn1.7.2<br>2.0.7-1.1.fc45.cldn1.7.3<br>2.0.7-1.1.fc45.cldn1.7.4 | 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-mailparse | 2.1.6-10.1.fc45.cldn1<br>3.1.2-1.1.fc45.cldn1<br>3.2.0-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-mcrypt | 1.0.9-3.1.fc45.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-memcache | 3.0.8-8.1.fc45.cldn1.5.6<br>4.0.5.1-1.1.fc45.cldn1<br>8.2-8.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-memcached | 2.2.0-9.1.fc45.cldn1<br>3.4.0-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-mongodb | 1.11.1-1.1.fc45.cldn1<br>1.16.2-2.1.fc45.cldn1<br>1.20.1-1.1.fc45.cldn1<br>1.21.12-1.1.fc45.cldn1<br>1.7.5-2.1.fc45.cldn1<br>1.9.2-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-mongodb2 | 2.5.5-1.1.fc45.cldn1 | 8.1 |
| php-pecl-msgpack | 0.5.7-2.1.fc45.cldn1<br>3.0.1-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-oauth | 1.2.3-11.1.fc45.cldn1<br>2.0.13-2.1.fc45.cldn1<br>2.0.6-3.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-openswoole | 4.10.0-1.1.fc45.cldn1<br>4.12.1-1.1.fc45.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-openswoole22 | 22.0.0-5.1.fc45.cldn1<br>22.1.2-3.1.fc45.cldn1 | 7.4, 8.0, 8.1 |
| php-pecl-opentelemetry | 1.4.2-1.1.fc45.cldn1 | 8.0, 8.1 |
| php-pecl-pcov | 0.9.0-1.1.fc45.cldn1<br>1.0.12-5.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-pq | 1.1.1-1.1.fc45.cldn1<br>2.2.3-7.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-propro | 1.0.2-2.1.fc45.cldn1<br>2.1.0-5.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-protobuf | 3.12.3-1.1.fc45.cldn1<br>3.24.3-1.1.fc45.cldn1<br>3.25.9-1.1.fc45.cldn1<br>4.33.6-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-ps | 1.4.4-3.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-psr | 0.6.1-1.1.fc45.cldn1<br>1.1.0-2.1.fc45.cldn1<br>1.2.0-3.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-radius | 1.3.0-1.1.fc45.cldn1<br>1.4.0-0.7.b1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-raphf | 1.1.2-2.1.fc45.cldn1<br>2.0.2-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-rdkafka | 3.1.2-2.1.fc45.cldn1.7.4<br>3.1.3-1.1.fc45.cldn1.5.6<br>3.1.3-1.1.fc45.cldn1.7.0<br>3.1.3-1.1.fc45.cldn1.7.1<br>3.1.3-1.1.fc45.cldn1.7.2<br>3.1.3-1.1.fc45.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-rdkafka4 | 4.1.2-2.1.fc45.cldn1.5.6<br>4.1.2-2.1.fc45.cldn1.7.0<br>4.1.2-2.1.fc45.cldn1.7.1<br>4.1.2-2.1.fc45.cldn1.7.2<br>4.1.2-2.1.fc45.cldn1.7.3<br>4.1.2-2.1.fc45.cldn1.7.4 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-rdkafka5 | 5.0.2-1.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-rdkafka6 | 6.0.5-2.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-redis4 | 4.3.0-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-redis5 | 5.3.7-5.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-redis6 | 6.0.1-1.1.fc45.cldn1<br>6.3.0-3.1.fc45.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-rrd | 1.1.3-5.1.fc45.cldn1.5.6<br>2.0.3-13.1.fc45.cldn1<br>2.0.4-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-solr2 | 2.4.0-12.1.fc45.cldn1<br>2.5.1-5.1.fc45.cldn1<br>2.9.3-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-ssh2 | 0.13-3.1.fc45.cldn1<br>1.4.1-4.1.fc45.cldn1<br>1.5.0-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-stomp | 1.0.9-2.1.fc45.cldn1.5.6<br>2.0.3-4.1.fc45.cldn1.7.0<br>2.0.3-4.1.fc45.cldn1.7.1<br>2.0.3-4.1.fc45.cldn1.7.2<br>2.0.3-4.1.fc45.cldn1.7.3<br>2.0.3-4.1.fc45.cldn1.7.4<br>2.0.3-4.1.fc45.cldn1.8.0<br>2.0.3-4.1.fc45.cldn1.8.1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-swoole4 | 4.3.5-1.1.fc45.cldn1<br>4.5.10-1.1.fc45.cldn1<br>4.8.13-2.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-swoole5 | 5.1.8-1.1.fc45.cldn1 | 8.0, 8.1 |
| php-pecl-swoole6 | 6.1.10-1.1.fc45.cldn1 | 8.1 |
| php-pecl-uopz | 2.0.7-2.1.fc45.cldn1.5.6<br>5.0.2-1.1.fc45.cldn1.7.0<br>6.1.1-4.1.fc45.cldn1.7.1<br>6.1.1-4.1.fc45.cldn1.7.2<br>6.1.1-4.1.fc45.cldn1.7.3<br>6.1.1-4.1.fc45.cldn1.7.4<br>7.1.1-6.1.fc45.cldn1.8.0<br>7.1.1-6.1.fc45.cldn1.8.1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-uploadprogress | 1.1.4-1.1.fc45.cldn1<br>2.0.2-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-uuid | 1.0.4-16.1.fc45.cldn1<br>1.3.0-4.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-vips | 1.0.13-4.1.fc45.cldn1.7.0<br>1.0.13-4.1.fc45.cldn1.7.1<br>1.0.13-4.1.fc45.cldn1.7.2<br>1.0.13-4.1.fc45.cldn1.7.3<br>1.0.13-4.1.fc45.cldn1.7.4<br>1.0.13-4.1.fc45.cldn1.8.0<br>1.0.13-4.1.fc45.cldn1.8.1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-xdebug | 2.5.5-4.1.fc45.cldn1<br>2.8.1-1.1.fc45.cldn1<br>2.9.8-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-xdebug3 | 3.1.5-1.1.fc45.cldn1<br>3.5.3-1.1.fc45.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-xhprof | 0.9.4-7.1.fc45.cldn1<br>2.3.10-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-xlswriter | 3.0.0-2.1.fc45.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-xmlrpc | 1.0.0~rc3-12.1.fc45.cldn1 | 8.0, 8.1 |
| php-pecl-yac | 0.9.2-4.1.fc45.cldn1<br>2.3.1-10.1.fc45.cldn1<br>3.0.1-1.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-yaml | 1.3.2-1.1.fc45.cldn1<br>2.0.4-4.1.fc45.cldn1<br>2.3.0-3.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-pecl-zip | 1.22.8-1.1.fc45.cldn1 | 5.6 |
| php-pecl-zmq | 1.1.3-21.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |
| php-phalcon4 | 4.1.2-1.1.fc45.cldn1 | 7.2, 7.3, 7.4 |
| php-phalcon5 | 5.10.0-1.1.fc45.cldn1<br>5.23.0-2.1.fc45.cldn1<br>5.3.1-1.1.fc45.cldn1 | 7.4, 8.0, 8.1 |
| php-pinba | 1.8.2-1.1.fc45.cldn1 | 8.0, 8.1 |
| php-zstd | 0.10.0-2.1.fc45.cldn1<br>0.17.0-1.1.fc45.cldn1<br>0.18.0-2.1.fc45.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1 |

## Our changes (top changelog entry of our builds)

### php-ast

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-libvirt

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- our fix (where needed): libvirt-php.h defines ATTRIBUTE_UNUSED when the libvirt headers do not (recent libvirt)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 15 defaults to C23)

### php-lz4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-amqp

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-apcu

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-apcu-bc

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-apfd

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-decimal

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-dio

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-ds

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-excimer

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-gearman

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: configured with --with-gearman=/usr/lib64/php-cldn/gearman (private php-cldn-gearman)
- build-env: linked with the C++ runtime (-lstdc++) and libuuid (-luuid), for the static private libgearman
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: built against the private php-cldn-gearman (instead of libgearman-devel), linked statically with its symbols hidden

### php-pecl-geoip

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-gmagick

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 15 defaults to C23)

### php-pecl-gnupg

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-http

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-igbinary

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-imagick

- rebuild for this release (php-repos.clouding.io)
- build-env: built --with im6 against the private ImageMagick 6 (php-cldn-imagemagick: Debian 12's
- security-maintained ImageMagick 6.9.11.60 under /usr/lib64/php-cldn/imagemagick, found through the
- extension's RPATH; the system ImageMagick is neither used nor replaced)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-inotify

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-json-post

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-jsonc

- rebuild for this release (php-repos.clouding.io)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP 5.6 phpize macros use $SED before Fedora's libtool sets it: no header files were installed)

### php-pecl-libsodium

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-libsodium2

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-lua

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-mailparse

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-mcrypt

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-memcache

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-memcached

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- our fix (where needed): php_memcached_server.c includes <arpa/inet.h> for inet_ntoa() (implicit declaration, an error for GCC >= 14)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: libmemcached-awesome of the distribution (Remi's own libmemcached-awesome package is not in our repository)

### php-pecl-mongodb

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: bundled libmongoc (the system mongo-c-driver 1.30 lacks symbols of mongodb 1.11)
- build-env: bundled libbson / libmongoc (Fedora 45 has no mongo-c-driver 1.x)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 15 defaults to C23)

### php-pecl-mongodb2

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-msgpack

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-oauth

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-openswoole

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: C++ compiled with -include cstdint (swoole_proxy.h uses uint8_t without including it; GCC 14/15)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)

### php-pecl-openswoole22

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-opentelemetry

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-pcov

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-pq

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)

### php-pecl-propro

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-protobuf

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-ps

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-psr

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-radius

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-raphf

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-rdkafka

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-rdkafka4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: librdkafka of the distribution (Remi's own librdkafka package is not in our repository)

### php-pecl-rdkafka5

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: librdkafka of the distribution (Remi's own librdkafka package is not in our repository)

### php-pecl-rdkafka6

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: librdkafka of the distribution (Remi's own librdkafka package is not in our repository)

### php-pecl-redis4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-redis5

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-redis6

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- PHP < 8.0: ZEND_UNREACHABLE() fallback definition (ZEND_ASSUME(0)) added to library.c (phpredis 6.3 uses the PHP 8 macro)

### php-pecl-rrd

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- our fix (where needed): rrd.c includes <rrd_client.h> for rrdc_disconnect() (implicit declaration, an error for GCC >= 14)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 15 defaults to C23)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-solr2

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-ssh2

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-stomp

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-swoole4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: C++ compiled with -include cstdint (swoole_proxy.h uses uint8_t without including it; GCC 14/15)
- build-env: Python byte-compile errors not fatal (two Python 2 example scripts installed as documentation)
- our fix: src/protocol/ssl.c SSLv3 guard extended to OpenSSL < 4 (OpenSSL 4 removed the SSLv3 methods)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)

### php-pecl-swoole5

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-swoole6

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-uopz

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)
- our fix (where present): uopz_try_addref() declared void (src/function.c had no return type, an error for GCC >= 14)

### php-pecl-uploadprogress

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-uuid

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-vips

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-xdebug

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: which added to the build dependencies (debugclient's buildconf uses it to find libtool)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-xdebug3

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-xhprof

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-xlswriter

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-xmlrpc

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-yac

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-yaml

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pecl-zip

- rebuild for this release (php-repos.clouding.io)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP 5.6 phpize macros use $SED before Fedora's libtool sets it: no header files were installed)

### php-pecl-zmq

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-phalcon4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-phalcon5

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

### php-pinba

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- Fedora 45 build-env: built with protobuf3-c-devel (protobuf-c 1.5.2 under its Fedora 45 name)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 15 defaults to C23)

### php-zstd

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: built --without apcu (PHP 5.x, as the spec says; the APCu serializer needs PHP 7)
- Fedora 45 build-env: configure run with SED=/usr/bin/sed preset (PHP < 7.4 phpize macros use $SED before libtool sets it)
- Fedora 45 build-env: %patchN written as %patch -P N (rpm 4.20); C compiled with -std=gnu17 -Wno-error=incompatible-pointer-types (GCC 15 defaults to C23)

Tests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, FastCGI, FPM and the Apache module (tests/sapitest-rpm.sh), in fresh containers of this release.
