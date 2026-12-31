# PECL extensions: RHEL 10 / AlmaLinux 10 / Rocky 10

Rebuilt from Remi Collet's PECL source RPMs (`sources/rpm/remi-pecl`, the version Remi builds for each PHP collection), or repackaged with updated RPM header metadata (`.remi+cldn1`), for every PHP version we publish.

Install: `yum`/`dnf install phpXY-php-pecl-<extension>` from the php-repos.clouding.io repository of this release.

| Package | Version-release | PHP versions |
|---|---|---|
| php-ast | 1.0.14-2.1.el10.cldn1<br>1.1.3-5.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| [php-iliaal-statgrab](php-iliaal-statgrab/) | 2.3.2-1.1.el10.cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-libvirt | 0.5.6-1.1.el10.cldn1<br>0.5.8-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-lz4 | 0.6.0-1.1.el10.cldn1<br>0.7.0-1.1.el10.cldn1<br>0.8.0-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-mariadb-mysqlnd-ed25519](php-mariadb-mysqlnd-ed25519/) | 1.0.2-1.1.el10.cldn1 | 8.1 |
| [php-mariadb-mysqlnd-parsec](php-mariadb-mysqlnd-parsec/) | 1.0.1-1.1.el10.cldn1 | 8.1 |
| [php-noisebynorthwest-php-spx](php-noisebynorthwest-php-spx/) | 0.4.22-1.1.el10.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-amqp | 1.10.2-3.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-apcu | 4.0.11-2.1.el10.cldn1<br>5.1.28-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-apcu-bc | 1.0.5-6.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-apfd | 1.0.3-7.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-cassandra](php-pecl-cassandra/) | 1.3.2-13.el10.remi+cldn1 | 8.5 |
| php-pecl-decimal | 1.5.0-3.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-dio | 0.2.2-1.1.el10.cldn1.5.6<br>0.2.2-1.1.el10.cldn1.7.0<br>0.2.2-1.1.el10.cldn1.7.1<br>0.2.2-1.1.el10.cldn1.7.2<br>0.2.2-1.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-ds | 1.3.0-6.1.el10.cldn1<br>1.4.0-3.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-env](php-pecl-env/) | 0.2.1-14.1.el10.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-excimer | 1.2.7-1.1.el10.cldn1 | 7.1, 7.2, 7.3 |
| php-pecl-gearman | 1.1.2-8.1.el10.cldn1.5.6<br>2.1.3-1.1.el10.cldn1.7.0<br>2.1.4-2.1.el10.cldn1.7.1<br>2.2.1-2.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-geoip | 1.1.1-18.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-gmagick | 1.1.7-0.7.RC3.1.el10.cldn1<br>2.0.6~RC1-14.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-gnupg | 1.5.4-1.1.el10.cldn1.5.6<br>1.5.4-1.1.el10.cldn1.7.0<br>1.5.4-1.1.el10.cldn1.7.1<br>1.5.4-1.1.el10.cldn1.7.2<br>1.5.4-1.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-grpc](php-pecl-grpc/) | 1.82.0-1.el10.remi+cldn1<br>1.85.2-1.el10.remi+cldn1 | 7.4, 8.0, 8.1 |
| php-pecl-http | 2.6.0-2.1.el10.cldn1<br>3.3.0-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-igbinary | 2.0.8-1.1.el10.cldn1.5.6<br>3.2.16-8.1.el10.cldn1.7.0<br>3.2.16-8.1.el10.cldn1.7.1<br>3.2.16-8.1.el10.cldn1.7.2<br>3.2.16-8.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-imagick | 3.8.1-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-inotify | 0.1.6-6.1.el10.cldn1<br>3.0.1-2.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-interbase](php-pecl-interbase/) | 1.0.0~DEV.20190523-7.1.el10.cldn1 | 7.4 |
| php-pecl-json-post | 1.1.0-6.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-jsonc | 1.3.10-3.1.el10.cldn2 | 5.6 |
| php-pecl-libsodium | 1.0.7-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2 |
| php-pecl-libsodium2 | 2.0.23-1.1.el10.cldn1 | 7.0, 7.1 |
| php-pecl-lua | 1.1.0-6.1.el10.cldn1.5.6<br>2.0.7-1.1.el10.cldn1.7.0<br>2.0.7-1.1.el10.cldn1.7.1<br>2.0.7-1.1.el10.cldn1.7.2<br>2.0.7-1.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-mailparse | 2.1.6-10.1.el10.cldn1<br>3.1.2-1.1.el10.cldn1<br>3.2.0-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-mcrypt | 1.0.9-3.1.el10.cldn1 | 7.2, 7.3 |
| php-pecl-memcache | 3.0.8-8.1.el10.cldn1.5.6<br>4.0.5.1-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-memcached | 2.2.0-9.1.el10.cldn1<br>3.4.0-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-mogilefs](php-pecl-mogilefs/) | 0.9.3.1-11.1.el10.cldn1 | 7.4 |
| php-pecl-mongo | 1.6.16-2.1.el10.cldn1.5.6 | 5.6 |
| [php-pecl-mongodb](php-pecl-mongodb/) | 1.11.1-1.1.el10.cldn1<br>1.16.2-2.1.el10.cldn2<br>1.7.5-2.1.el10.cldn1<br>1.9.2-2.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-msgpack | 0.5.7-2.1.el10.cldn1<br>3.0.1-2.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-mysqlnd-krb](php-pecl-mysqlnd-krb/) | 1.0.0-2.1.el10.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-oauth | 1.2.3-11.1.el10.cldn1<br>2.0.13-2.1.el10.cldn1<br>2.0.6-3.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-openswoole | 4.10.0-1.1.el10.cldn1 | 7.2, 7.3 |
| php-pecl-pcov | 0.9.0-1.1.el10.cldn1<br>1.0.12-5.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-pcsc](php-pecl-pcsc/) | 0.5.1-3.1.el10.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-pq | 1.1.1-1.1.el10.cldn1<br>2.2.3-7.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-propro | 1.0.2-2.1.el10.cldn1<br>2.1.0-5.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-protobuf | 3.12.3-1.1.el10.cldn1<br>3.24.3-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-ps](php-pecl-ps/) | 1.4.4-3.1.el10.cldn1<br>1.4.4-3.1.el10.cldn2 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-psr | 0.6.1-1.1.el10.cldn1<br>1.1.0-2.1.el10.cldn1<br>1.2.0-3.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-radius | 1.3.0-1.1.el10.cldn1<br>1.4.0-0.7.b1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-raphf | 1.1.2-2.1.el10.cldn1<br>2.0.2-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-rdkafka | 3.1.3-1.1.el10.cldn1.5.6<br>3.1.3-1.1.el10.cldn1.7.0<br>3.1.3-1.1.el10.cldn1.7.1<br>3.1.3-1.1.el10.cldn1.7.2<br>3.1.3-1.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-rdkafka4 | 4.1.2-2.1.el10.cldn1.5.6<br>4.1.2-2.1.el10.cldn1.7.0<br>4.1.2-2.1.el10.cldn1.7.1<br>4.1.2-2.1.el10.cldn1.7.2<br>4.1.2-2.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-rdkafka5 | 5.0.2-1.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-rdkafka6 | 6.0.5-2.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-redis4 | 4.3.0-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-redis5 | 5.3.7-5.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-redis6 | 6.0.1-1.1.el10.cldn1 | 7.2, 7.3 |
| php-pecl-rrd | 1.1.3-5.1.el10.cldn1.5.6<br>2.0.3-13.1.el10.cldn1<br>2.0.4-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-sdl](php-pecl-sdl/) | 2.7.0-2.el10.remi+cldn1<br>2.7.0-3.el10.remi+cldn1 | 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-sdl-ttf](php-pecl-sdl-ttf/) | 0.3.0-2.el10.remi+cldn1 | 7.4 |
| [php-pecl-simple-kafka-client](php-pecl-simple-kafka-client/) | 0.1.4-6.el10.remi+cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-skywalking](php-pecl-skywalking/) | 5.0.1-3.1.el10.cldn1<br>5.0.1-4.1.el10.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-solr2 | 2.4.0-12.1.el10.cldn1<br>2.5.1-5.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-ssh2 | 0.13-3.1.el10.cldn1<br>1.4.1-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-stomp | 1.0.9-2.1.el10.cldn1.5.6<br>2.0.3-4.1.el10.cldn1.7.0<br>2.0.3-4.1.el10.cldn1.7.1<br>2.0.3-4.1.el10.cldn1.7.2<br>2.0.3-4.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-swoole4 | 4.3.5-1.1.el10.cldn1<br>4.5.10-1.1.el10.cldn1<br>4.8.13-2.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-uopz | 2.0.7-2.1.el10.cldn1.5.6<br>5.0.2-1.1.el10.cldn1.7.0<br>6.1.1-4.1.el10.cldn1.7.1<br>6.1.1-4.1.el10.cldn1.7.2<br>6.1.1-4.1.el10.cldn1.7.3 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-uploadprogress | 1.1.4-1.1.el10.cldn1<br>2.0.2-2.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-uuid | 1.0.4-16.1.el10.cldn1<br>1.3.0-4.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-varnish](php-pecl-varnish/) | 1.2.6-2.1.el10.cldn1<br>1.2.6-3.1.el10.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-vips | 1.0.13-4.1.el10.cldn1.7.0<br>1.0.13-4.1.el10.cldn1.7.1<br>1.0.13-4.1.el10.cldn1.7.2<br>1.0.13-4.1.el10.cldn1.7.3 | 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-weakreference-bc](php-pecl-weakreference-bc/) | 0.4.1-1.el10.remi+cldn1 | 7.4 |
| php-pecl-xdebug | 2.5.5-4.1.el10.cldn1<br>2.8.1-1.1.el10.cldn1<br>2.9.8-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-xdebug3 | 3.1.5-1.1.el10.cldn1 | 7.2, 7.3 |
| php-pecl-xhprof | 0.9.4-7.1.el10.cldn1<br>2.3.10-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-xlswriter | 3.0.0-2.1.el10.cldn1 | 7.0, 7.1, 7.2, 7.3 |
| php-pecl-yac | 0.9.2-4.1.el10.cldn1<br>2.3.1-10.1.el10.cldn1<br>3.0.1-1.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-yaml | 1.3.2-1.1.el10.cldn1<br>2.0.4-4.1.el10.cldn1<br>2.3.0-3.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-pecl-zip | 1.22.8-1.1.el10.cldn2 | 5.6 |
| php-pecl-zmq | 1.1.3-21.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| php-phalcon4 | 4.1.2-1.1.el10.cldn1 | 7.2, 7.3 |
| php-zstd | 0.10.0-2.1.el10.cldn1<br>0.17.0-1.1.el10.cldn1<br>0.18.0-2.1.el10.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |

## Our changes (top changelog entry of our builds)

### php-ast

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-iliaal-statgrab

- Link bundled vendor/libstatgrab without log4cplus and defer sg_init(1) to post-fork RINIT to fix php-fpm SIGTERM deadlock in futex_wait_queue

### php-libvirt

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-lz4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-mariadb-mysqlnd-ed25519

- Clear mysqlnd plugin registry pointer in MSHUTDOWN before dlclose to prevent SIGSEGV on Apache graceful reload

### php-mariadb-mysqlnd-parsec

- Clear mysqlnd plugin registry pointer in MSHUTDOWN before dlclose to prevent SIGSEGV on Apache graceful reload

### php-noisebynorthwest-php-spx

- Do not crash in spx_profiler_full_report_set_custom_metadata_str() when profiling is not started; free the earlier string.

### php-pecl-amqp

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-apcu

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-apcu-bc

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-apfd

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-cassandra

- Link cassandra.so with -Wl,-Bsymbolic and version script to prevent PHP 8.5 ELF symbol collision with decimal/ds

### php-pecl-decimal

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-dio

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-ds

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-env

- Keep the full length of the values of env.file (PHP 7 and 8).

### php-pecl-excimer

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-gearman

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: configured with --with-gearman=/usr/lib64/php-cldn/gearman (private php-cldn-gearman)
- build-env: linked with the C++ runtime (-lstdc++) and libuuid (-luuid), for the static private libgearman
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: built against the private php-cldn-gearman (instead of libgearman-devel), linked statically with its symbols hidden

### php-pecl-geoip

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-gmagick

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 14)

### php-pecl-gnupg

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-grpc

- Link grpc.so with -Wl,-z,nodelete (DF_1_NODELETE) to prevent post-dlclose SIGSEGV from detached event_engine threads on PHP <= 8.1

### php-pecl-http

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-igbinary

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-imagick

- rebuild for this release (php-repos.clouding.io)
- build-env: built --with im6 against the private ImageMagick 6 (php-cldn-imagemagick: Debian 12's
- security-maintained ImageMagick 6.9.11.60 under /usr/lib64/php-cldn/imagemagick, found through the
- extension's RPATH; the system ImageMagick is neither used nor replaced)

### php-pecl-inotify

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-interbase

- Apply N21 php74-pecl-interbase 4-patch v2 series (refcount, links, lifetime, array-decimal-v2)

### php-pecl-json-post

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-jsonc

- rebuild for this release (php-repos.clouding.io)
- rebuild: maintainer/changelog address soporte@clouding.io

### php-pecl-libsodium

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-libsodium2

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-lua

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-mailparse

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-mcrypt

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: configured with --with-mcrypt=/usr/lib64/php-cldn/mcrypt (private php-cldn-mcrypt)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: built against the private php-cldn-mcrypt (instead of libmcrypt-devel), linked statically with its symbols hidden

### php-pecl-memcache

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-memcached

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- our fix (where needed): php_memcached_server.c includes <arpa/inet.h> for inet_ntoa() (implicit declaration, an error for GCC >= 14)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-mogilefs

- Correct the parameter types for PHP 7, memory errors in put() and the answer parser, and HTTP status handling in put() string mode.

### php-pecl-mongo

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-mongodb

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: bundled libmongoc (the system mongo-c-driver 1.30 lacks symbols of mongodb 1.11)
- EL10: build with bundled libbson/libmongoc/libmongocrypt (EPEL 10 moved to mongo-c-driver 2.x)
- Hide all bundled bson_*/mongoc_* symbols via -Wl,-Bsymbolic and mongodb-export.map (exporting only get_module)

### php-pecl-msgpack

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-mysqlnd-krb

- Report a failed Kerberos login as a connection error and check the data of the server.

### php-pecl-oauth

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-openswoole

- rebuild for this release (php-repos.clouding.io)
- build-env: C++ compiled with -include cstdint (swoole_proxy.h uses uint8_t without including it; GCC 14/15)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)

### php-pecl-pcov

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-pcsc

- Fix Zend resource UAF in scard_release_context, ref-zval handling in scard_connect, and hex buffer leak in scard_transmit

### php-pecl-pq

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)

### php-pecl-propro

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-protobuf

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-ps

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- Fix ps_delete() use-after-free on PHP 7/8 (pecl-ps-1.4.4-fix-delete-uaf.patch)

### php-pecl-psr

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-radius

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-raphf

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-rdkafka

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-rdkafka4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: librdkafka of the distribution (Remi's own librdkafka package is not in our repository)

### php-pecl-rdkafka5

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: librdkafka of the distribution (Remi's own librdkafka package is not in our repository)

### php-pecl-rdkafka6

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: built with the spec's move_to_opt option off: against the distribution's librdkafka (not Remi's own /opt librdkafka >= 2.2)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: librdkafka of the distribution (Remi's own librdkafka package is not in our repository)

### php-pecl-redis4

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-redis5

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-redis6

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-rrd

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- our fix (where needed): rrd.c includes <rrd_client.h> for rrdc_disconnect() (implicit declaration, an error for GCC >= 14)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types -Wno-error=implicit-int (GCC 14)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-sdl

- Declare string return types for SDL __toString() methods on PHP 8.2 through 8.5.

### php-pecl-sdl-ttf

- Relax php74-php-sdl requirement from >= 2.5.0 to >= 2.4.0 for EL10 (metadata-only repackage, byte-identical payload).

### php-pecl-simple-kafka-client

- Declare the incompatibility with rdkafka variants that register the same PHP constants.

### php-pecl-skywalking

- N21 SKYFIX: fix memory safety, bounds checks, leaks, JSON/UTF-8 escaping,
- thread-arg lifetime, and PHP 8.5 smart_string header compatibility
- (skywalking-5.0.1-memory.patch; supersedes skywalking-php85.patch)
- Gate sky_core_module_init to fpm-fcgi SAPI only
- (skywalking-5.0.1-fpm-only-init.patch) to prevent non-FPM dlclose SIGSEGV

### php-pecl-solr2

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-ssh2

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-stomp

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-swoole4

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: C++ compiled with -include cstdint (swoole_proxy.h uses uint8_t without including it; GCC 14/15)
- build-env: Python byte-compile errors not fatal (two Python 2 example scripts installed as documentation)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: libpq as libpq-devel (postgresql-devel resolves to postgresql-private-devel, without pg_config)

### php-pecl-uopz

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- our fix (where present): uopz_try_addref() declared void (src/function.c had no return type, an error for GCC >= 14)

### php-pecl-uploadprogress

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-uuid

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-varnish

- Fix buffer bounds, EOF/EINTR handling, and resource leaks in VarnishAdmin CLI client.

### php-pecl-vips

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-weakreference-bc

- Fix wr_store_track/wr_store_destroy SIGSEGV on freed object buckets and 64-bit handler key truncation

### php-pecl-xdebug

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: which added to the build dependencies (debugclient's buildconf uses it to find libtool)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-xdebug3

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

### php-pecl-xhprof

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-xlswriter

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-yac

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-yaml

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-pecl-zip

- rebuild for this release (php-repos.clouding.io)
- rebuild: maintainer/changelog address soporte@clouding.io

### php-pecl-zmq

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-phalcon4

- rebuild for this release (php-repos.clouding.io)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)

### php-zstd

- rebuild for this release (php-repos.clouding.io)
- build-env: build dependencies from the distribution, EPEL and php-repos.clouding.io (Remi's live repositories disabled)
- build-env: built --without apcu (PHP 5.x, as the spec says; the APCu serializer needs PHP 7)
- EL10 build-env: C compiled with -Wno-error=incompatible-pointer-types (GCC 14)

Tests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, FastCGI, FPM and the Apache module, in fresh containers of this release.
