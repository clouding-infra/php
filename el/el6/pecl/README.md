# PECL extensions: EL6

Rebuilt from Remi Collet's PECL source RPMs (sources/rpm/remi-pecl, the version Remi builds for each PHP collection), for every PHP version we publish; private copies (php-cldn-*, and on EL6 the per-collection phpXY-remi-* libraries) of the libraries this release lacks or has too old.

Install: `yum`/`dnf install phpXY-php-pecl-<extension>` from the php-repos.clouding.io repository of this release.

| Package | Version-release | PHP versions |
|---|---|---|
| php-ast | 1.0.14-2.1.el6.cldn1<br>1.1.3-5.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-lz4 | 0.6.0-1.1.el6.cldn1<br>0.7.0-1.1.el6.cldn1<br>0.8.0-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-amqp | 2.2.0-3.1.el6.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-apcu | 4.0.11-2.1.el6.cldn1<br>5.1.28-4.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-apcu-bc | 1.0.5-6.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-apfd | 1.0.3-7.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-decimal | 1.5.0-3.1.el6.cldn1<br>1.5.3-1.1.el6.cldn1<br>2.0.2-1.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-dio | 0.2.2-1.1.el6.cldn1.5.6<br>0.2.2-1.1.el6.cldn1.7.0<br>0.2.2-1.1.el6.cldn1.7.1<br>0.2.2-1.1.el6.cldn1.7.2<br>0.2.2-1.1.el6.cldn1.7.3<br>0.2.2-1.1.el6.cldn1.7.4<br>0.3.0-5.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-ds | 1.3.0-6.1.el6.cldn1<br>1.4.0-3.1.el6.cldn1<br>1.6.0-4.1.el6.cldn1<br>1.8.0-1.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-ds2 | 2.0.0-3.1.el6.cldn1 | 8.2, 8.3, 8.4, 8.5 |
| php-pecl-excimer | 1.2.7-1.1.el6.cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-gearman | 1.1.2-8.1.el6.cldn1.5.6<br>2.1.3-1.1.el6.cldn1.7.0<br>2.1.4-2.1.el6.cldn1.7.1<br>2.2.1-2.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-geoip | 1.1.1-18.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-gmagick | 1.1.7-0.7.RC3.1.el6.cldn1<br>2.0.6~RC1-14.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-gnupg | 1.5.4-1.1.el6.cldn1.5.6<br>1.5.4-1.1.el6.cldn1.7.0<br>1.5.4-1.1.el6.cldn1.7.1<br>1.5.4-1.1.el6.cldn1.7.2<br>1.5.4-1.1.el6.cldn1.7.3<br>1.5.4-1.1.el6.cldn1.7.4<br>1.5.4-1.1.el6.cldn1.8.0<br>1.5.4-1.1.el6.cldn1.8.1<br>1.5.4-1.1.el6.cldn1.8.2<br>1.5.4-1.1.el6.cldn1.8.3<br>1.5.4-1.1.el6.cldn1.8.4<br>1.5.4-1.1.el6.cldn1.8.5 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-http | 2.6.0-2.1.el6.cldn1<br>3.3.0-4.1.el6.cldn1<br>4.3.1-4.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-igbinary | 2.0.8-1.1.el6.cldn1.5.6<br>3.2.16-8.1.el6.cldn1.7.0<br>3.2.16-8.1.el6.cldn1.7.1<br>3.2.16-8.1.el6.cldn1.7.2<br>3.2.16-8.1.el6.cldn1.7.3<br>3.2.16-8.1.el6.cldn1.7.4<br>3.2.16-8.1.el6.cldn1.8.0<br>3.2.16-8.1.el6.cldn1.8.1<br>3.2.16-8.1.el6.cldn1.8.2<br>3.2.16-8.1.el6.cldn1.8.3<br>3.2.16-8.1.el6.cldn1.8.4<br>3.2.16-8.1.el6.cldn1.8.5 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-imagick | 3.8.1-4.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-imap | 1.0.3-2.1.el6.cldn1 | 8.4, 8.5 |
| php-pecl-inotify | 0.1.6-6.1.el6.cldn1<br>3.0.1-2.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-json-post | 1.1.0-6.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-jsonc | 1.3.10-3.1.el6.cldn1 | 5.6 |
| php-pecl-libsodium | 1.0.7-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-libsodium2 | 2.0.23-1.1.el6.cldn1 | 7.0, 7.1 |
| php-pecl-lua | 1.1.0-6.1.el6.cldn1.5.6<br>2.0.7-1.1.el6.cldn1.7.0<br>2.0.7-1.1.el6.cldn1.7.1<br>2.0.7-1.1.el6.cldn1.7.2<br>2.0.7-1.1.el6.cldn1.7.3<br>2.0.7-1.1.el6.cldn1.7.4 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-mailparse | 2.1.6-10.1.el6.cldn1<br>3.1.2-1.1.el6.cldn1<br>3.2.0-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-mcrypt | 1.0.9-3.1.el6.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-memcache | 3.0.8-8.1.el6.cldn1.5.6<br>4.0.5.1-1.1.el6.cldn1<br>8.2-8.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-mongo | 1.6.16-2.1.el6.cldn1.5.6 | 5.6 |
| php-pecl-mongodb | 1.11.1-1.1.el6.cldn1<br>1.16.2-2.1.el6.cldn1<br>1.20.1-1.1.el6.cldn1<br>1.21.12-1.1.el6.cldn1<br>1.7.5-2.1.el6.cldn1<br>1.9.2-2.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4 |
| php-pecl-mongodb2 | 2.5.5-1.1.el6.cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-msgpack | 0.5.7-2.1.el6.cldn1<br>3.0.1-2.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-oauth | 1.2.3-11.1.el6.cldn1<br>2.0.13-2.1.el6.cldn1<br>2.0.6-3.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-openswoole | 4.12.1-1.1.el6.cldn1 | 7.4, 8.0, 8.1, 8.2 |
| php-pecl-openswoole22 | 22.0.0-5.1.el6.cldn1<br>22.1.2-3.1.el6.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3 |
| php-pecl-openswoole25 | 25.2.0-3.1.el6.cldn1 | 8.2, 8.3, 8.4 |
| php-pecl-openswoole26 | 26.2.0-1.1.el6.cldn1 | 8.3, 8.4, 8.5 |
| php-pecl-opentelemetry | 1.4.2-1.1.el6.cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-pcov | 0.9.0-1.1.el6.cldn1<br>1.0.12-5.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-pq | 1.1.1-1.1.el6.cldn1<br>2.2.3-7.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-propro | 1.0.2-2.1.el6.cldn1<br>2.1.0-5.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-protobuf | 3.12.3-1.1.el6.cldn1<br>3.24.3-1.1.el6.cldn1<br>3.25.9-1.1.el6.cldn1<br>4.33.6-2.1.el6.cldn1<br>5.36.2-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-protobuf4 | 4.0.0~RC2-1.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-ps | 1.4.4-3.1.el6.cldn2 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-pspell | 1.0.1-4.1.el6.cldn1 | 8.4, 8.5 |
| php-pecl-psr | 0.6.1-1.1.el6.cldn1<br>1.1.0-2.1.el6.cldn1<br>1.2.0-3.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3 |
| php-pecl-radius | 1.3.0-1.1.el6.cldn1<br>1.4.0-0.7.b1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-raphf | 1.1.2-2.1.el6.cldn1<br>2.0.2-4.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-rdkafka6 | 6.0.5-2.1.el6.cldn1 | 7.4, 8.0, 8.1, 8.2 |
| php-pecl-redis4 | 4.3.0-4.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-redis5 | 5.3.7-5.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3 |
| php-pecl-redis6 | 6.0.1-1.1.el6.cldn1<br>6.3.0-3.1.el6.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-rrd | 1.1.3-5.1.el6.cldn1.5.6<br>2.0.3-13.1.el6.cldn1<br>2.0.4-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-solr | 1.1.1-1.1.el6.cldn1.5.6 | 5.6 |
| php-pecl-solr2 | 2.4.0-12.1.el6.cldn1<br>2.5.1-5.1.el6.cldn1<br>2.9.3-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-ssh2 | 0.13-3.1.el6.cldn1<br>1.4.1-4.1.el6.cldn1<br>1.5.0-2.1.el6.cldn1 | 5.6, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-stomp | 1.0.9-2.1.el6.cldn1.5.6<br>2.0.3-4.1.el6.cldn1.7.0<br>2.0.3-4.1.el6.cldn1.7.1<br>2.0.3-4.1.el6.cldn1.7.2<br>2.0.3-4.1.el6.cldn1.7.3<br>2.0.3-4.1.el6.cldn1.7.4<br>2.0.3-4.1.el6.cldn1.8.0<br>2.0.3-4.1.el6.cldn1.8.1<br>2.0.3-4.1.el6.cldn1.8.2<br>2.0.3-4.1.el6.cldn1.8.3<br>2.0.3-4.1.el6.cldn1.8.4<br>2.0.3-4.1.el6.cldn1.8.5 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-swoole4 | 4.8.13-2.1.el6.cldn1 | 7.4, 8.0, 8.1, 8.2 |
| php-pecl-swoole5 | 5.1.8-1.1.el6.cldn1 | 8.0, 8.1, 8.2, 8.3 |
| php-pecl-swoole6 | 6.1.10-1.1.el6.cldn1<br>6.2.4-1.1.el6.cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-uopz | 2.0.7-2.1.el6.cldn1.5.6<br>5.0.2-1.1.el6.cldn1.7.0<br>6.1.1-4.1.el6.cldn1.7.1<br>6.1.1-4.1.el6.cldn1.7.2<br>6.1.1-4.1.el6.cldn1.7.3<br>6.1.1-4.1.el6.cldn1.7.4<br>7.1.1-6.1.el6.cldn1.8.0<br>7.1.1-6.1.el6.cldn1.8.1<br>7.1.1-6.1.el6.cldn1.8.2<br>7.1.1-6.1.el6.cldn1.8.3 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3 |
| php-pecl-uploadprogress | 1.1.4-1.1.el6.cldn1<br>2.0.2-2.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-uuid | 1.0.4-16.1.el6.cldn1<br>1.3.0-4.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-xdebug | 2.5.5-4.1.el6.cldn1<br>2.8.1-1.1.el6.cldn1<br>2.9.8-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| php-pecl-xdebug3 | 3.1.5-1.1.el6.cldn1<br>3.5.3-1.1.el6.cldn1 | 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-xhprof | 0.9.4-7.1.el6.cldn1<br>2.3.10-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-xlswriter | 3.0.0-2.1.el6.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-xmlrpc | 1.0.0~rc3-12.1.el6.cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-yac | 0.9.2-4.1.el6.cldn1<br>2.3.1-10.1.el6.cldn1<br>3.0.1-1.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-yaml | 1.3.2-1.1.el6.cldn1<br>2.0.4-4.1.el6.cldn1<br>2.3.0-3.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pecl-zip | 1.22.8-1.1.el6.cldn1 | 5.6 |
| php-pecl-zmq | 1.1.3-21.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-phalcon4 | 4.1.2-1.1.el6.cldn1 | 7.2, 7.3, 7.4 |
| php-phalcon5 | 5.10.0-1.1.el6.cldn1<br>5.23.0-2.1.el6.cldn1<br>5.3.1-1.1.el6.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-pinba | 1.1.2-1.1.el6.cldn1<br>1.8.2-1.1.el6.cldn1 | 7.0, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| php-zstd | 0.10.0-2.1.el6.cldn1<br>0.17.0-1.1.el6.cldn1<br>0.18.0-2.1.el6.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |

## Our changes (top changelog entry of our builds)

### php-ast

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-lz4

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-amqp

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php74 (instead of librabbitmq-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php80 (instead of librabbitmq-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php81 (instead of librabbitmq-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php82 (instead of librabbitmq-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php83 (instead of librabbitmq-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php84 (instead of librabbitmq-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-rabbitmq-php85 (instead of librabbitmq-devel), linked statically with its symbols hidden

### php-pecl-apcu

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-apcu-bc

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)

### php-pecl-apfd

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-decimal

- rebuild for this release (php-repos.clouding.io)
- build-env: configured with --with-libmpdec-path=/usr/lib64/php-cldn/mpdecimal (private php-cldn-mpdecimal)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- build-env: built against the private php-cldn-mpdecimal (instead of mpdecimal-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-dio

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-ds

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-ds2

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-excimer

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-gearman

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-geoip

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-gmagick

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-gnupg

- rebuild for this release (php-repos.clouding.io)
- build-env: configured with --with-gnupg=/usr/lib64/php-cldn/gpgme (private php-cldn-gpgme)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- build-env: built against the private php-cldn-gpgme (instead of gpgme-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-http

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- build-env: built against the private php-cldn-icu (instead of pkgconfig(icu-i18n); under /usr/lib64/php-cldn/icu, through the RPATH)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- build-env: built against the libcurl of our php80 collection build (php80-cldn-libs, /opt/remi/php80/root/usr, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- build-env: built against the libcurl of our php81 collection build (php81-cldn-libs, /opt/remi/php81/root/usr, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- build-env: built against the libcurl of our php82 collection build (php82-cldn-libs, /opt/remi/php82/root/usr, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- build-env: built against the libcurl of our php83 collection build (php83-cldn-libs, /opt/remi/php83/root/usr, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- build-env: built against the libcurl of our php84 collection build (php84-cldn-libs, /opt/remi/php84/root/usr, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- build-env: built against the libcurl of our php85 collection build (php85-cldn-libs, /opt/remi/php85/root/usr, RPATH), as PHP's own curl extension there (its curl-config made from its libcurl.pc, build only)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-igbinary

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-imagick

- rebuild for this release (php-repos.clouding.io)
- build-env: built --with im6 against the private ImageMagick 6 (php-cldn-imagemagick: Debian 12's
- security-maintained ImageMagick 6.9.11.60 under /usr/lib64/php-cldn/imagemagick, found through the
- extension's RPATH; the system ImageMagick is neither used nor replaced)
- EL6 build-env: the source tarball named and unpacked explicitly (no forge macros in this rpm)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)

### php-pecl-imap

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: cyrus-sasl-devel / krb5-devel by name, their pkg-config files generated (EL6 ships none)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-inotify

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env (our fix): IN_EXCL_UNLINK defined (0x04000000) where glibc 2.12 does not define it
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-json-post

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-jsonc

- rebuild for EL6 (php-repos.clouding.io)
- EL6 build-env: devtoolset-9 GCC 9 (as the EL6 PHP build itself)

### php-pecl-libsodium

- rebuild for this release (php-repos.clouding.io)
- build-env: configured with --with-libsodium=/usr/lib64/php-cldn/libsodium (private php-cldn-libsodium)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- build-env: built against the private php-cldn-libsodium (instead of pkgconfig(libsodium)), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)

### php-pecl-libsodium2

- rebuild for this release (php-repos.clouding.io)
- build-env: configured with --with-libsodium=/usr/lib64/php-cldn/libsodium (private php-cldn-libsodium)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- build-env: built against the private php-cldn-libsodium (instead of pkgconfig(libsodium)), linked statically with its symbols hidden

### php-pecl-lua

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)

### php-pecl-mailparse

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-mcrypt

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-memcache

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-mongo

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no ASL 2.0)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config

### php-pecl-mongodb

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no ASL 2.0)
- EL6 build-env: C compiled as gnu99 (bundled libbson: posix_memalign instead of C11 aligned_alloc, absent from glibc 2.12)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND ISC AND MIT AND Zlib AND BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- build-env: built against the private php-cldn-icu (instead of pkgconfig(icu-uc); under /usr/lib64/php-cldn/icu, through the RPATH)
- build-env: built against the private php-cldn-snappy (instead of snappy-devel; under /usr/lib64/php-cldn/snappy, through the RPATH)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-snappy (instead of pkgconfig(snappy); under /usr/lib64/php-cldn/snappy, through the RPATH)
- build-env: built against the private php-cldn-utf8proc (instead of pkgconfig(libutf8proc)), linked statically with its symbols hidden
- EL6 build-env: cyrus-sasl-devel / krb5-devel by name, their pkg-config files generated (EL6 ships none)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)

### php-pecl-mongodb2

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND ISC AND MIT AND Zlib AND BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-snappy (instead of pkgconfig(snappy); under /usr/lib64/php-cldn/snappy, through the RPATH)
- build-env: built against the private php-cldn-utf8proc (instead of pkgconfig(libutf8proc)), linked statically with its symbols hidden
- EL6 build-env: cyrus-sasl-devel / krb5-devel by name, their pkg-config files generated (EL6 ships none)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-msgpack

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-oauth

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-openswoole

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: PostgreSQL client from php74-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- EL6 build-env: PostgreSQL client from php80-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php81-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php82-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)

### php-pecl-openswoole22

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: PostgreSQL client from php74-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- EL6 build-env: PostgreSQL client from php80-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php81-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php82-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php83-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)

### php-pecl-openswoole25

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: PostgreSQL client from php82-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- EL6 build-env: PostgreSQL client from php83-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php84-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)

### php-pecl-openswoole26

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: PostgreSQL client from php83-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- EL6 build-env: PostgreSQL client from php84-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: PostgreSQL client from php85-cldn-libs (--with-postgres, through a link tree to its include and lib64)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-opentelemetry

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-pcov

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-pq

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: our private static libpq 13 (php-cldn-libpq, symbols hidden; EL6's postgresql-devel 8.4 is too old)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env: libpq of php74-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libpq of php80-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libpq of php81-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libpq of php82-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libpq of php83-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libpq of php84-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libpq of php85-cldn-libs (--with-pq: a pg_config for it in the build container)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-propro

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)

### php-pecl-protobuf

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause and MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-protobuf4

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)

### php-pecl-ps

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- Fix ps_delete() use-after-free on PHP 7/8 (pecl-ps-1.4.4-fix-delete-uaf.patch)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

Published source packaging:

- [PHP 7.0](php-pecl-ps/php7.0/)
- [PHP 7.1](php-pecl-ps/php7.1/)
- [PHP 7.2](php-pecl-ps/php7.2/)
- [PHP 7.3](php-pecl-ps/php7.3/)
- [PHP 7.4](php-pecl-ps/php7.4/)
- [PHP 8.0](php-pecl-ps/php8.0/)
- [PHP 8.1](php-pecl-ps/php8.1/)
- [PHP 8.2](php-pecl-ps/php8.2/)
- [PHP 8.3](php-pecl-ps/php8.3/)
- [PHP 8.4](php-pecl-ps/php8.4/)
- [PHP 8.5](php-pecl-ps/php8.5/)

### php-pecl-pspell

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-psr

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)

### php-pecl-radius

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)

### php-pecl-raphf

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-rdkafka6

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: run-time requirement on this collection's librdkafka without the build-time version floor (pkg-config cannot read it there)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: librdkafka from php74-remi-librdkafka (built against this collection's OpenSSL, php74-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: librdkafka from php80-remi-librdkafka (built against this collection's OpenSSL, php80-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: librdkafka from php81-remi-librdkafka (built against this collection's OpenSSL, php81-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: librdkafka from php82-remi-librdkafka (built against this collection's OpenSSL, php82-cldn-libs)

### php-pecl-redis4

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)

### php-pecl-redis5

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)

### php-pecl-redis6

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- PHP < 8.0: ZEND_UNREACHABLE() fallback definition (ZEND_ASSUME(0)) added to library.c (phpredis 6.3 uses the PHP 8 macro)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-rrd

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-solr

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)

### php-pecl-solr2

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-ssh2

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php74-remi-libssh2 (built against this collection's OpenSSL, php74-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php80-remi-libssh2 (built against this collection's OpenSSL, php80-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php81-remi-libssh2 (built against this collection's OpenSSL, php81-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php82-remi-libssh2 (built against this collection's OpenSSL, php82-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php83-remi-libssh2 (built against this collection's OpenSSL, php83-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php84-remi-libssh2 (built against this collection's OpenSSL, php84-cldn-libs)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: libssh2 from php85-remi-libssh2 (built against this collection's OpenSSL, php85-cldn-libs)

### php-pecl-stomp

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-swoole4

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause AND MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)

### php-pecl-swoole5

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause AND MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of brotli-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)

### php-pecl-swoole6

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: ODBC build dependency unixODBC-devel (no pkgconfig(odbc) there)
- EL6 build-env: built without the Firebird driver (no firebird-devel on EL6)
- EL6 build-env: built without c-ares (EL6's c-ares is too old; swoole's own DNS resolver is used)
- EL6 build-env: compiled with -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -D__STDC_CONSTANT_MACROS (glibc 2.12 C++ inttypes)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0 AND BSD-3-Clause AND MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-brotli (instead of pkgconfig(libbrotlienc) pkgconfig(libbrotlidec)), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-uopz

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)

### php-pecl-uploadprogress

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-uuid

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no LGPLv2+)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no LGPL-2.1-or-later)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-xdebug

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)

### php-pecl-xdebug3

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Xdebug-1.03)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-xhprof

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no ASL 2.0)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no Apache-2.0)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config

### php-pecl-xlswriter

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: C compiled with -Dz_off64_t=off64_t (zlib 1.2.3 has no z_off64_t; bundled minizip)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-2-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-xmlrpc

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01 AND MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-yac

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no PHP-3.01)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-yaml

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pecl-zip

- rebuild for EL6 (php-repos.clouding.io)
- EL6 build-env: devtoolset-9 GCC 9 (as the EL6 PHP build itself)

### php-pecl-zmq

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-phalcon4

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)

### php-phalcon5

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no BSD-3-Clause)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: GNU make of devtoolset-9 as make (the system make does not finish on phalcon's generated Makefile)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-pinba

- rebuild for this release (php-repos.clouding.io)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no %doc)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no LGPL-2.1-or-later)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- build-env: built against the private php-cldn-protobuf-c (instead of protobuf-c-devel), linked statically with its symbols hidden
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

### php-zstd

- rebuild for this release (php-repos.clouding.io)
- build-env: built --without apcu (PHP 5.x, as the spec says; the APCu serializer needs PHP 7)
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT and BSD)
- EL6 build-env (rpm 4.8.0): weak dependencies removed, libpq as postgresql-devel; forge macros of redhat-rpm-config
- EL6 build-env: license files listed with %doc (rpm 4.8 has no MIT)
- EL6 build-env: curl/libxml2/libpq/sqlite from php74-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php80-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php81-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php82-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php83-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php84-cldn-libs (as the PHP packages of the collection)
- EL6 build-env: curl/libxml2/libpq/sqlite from php85-cldn-libs (as the PHP packages of the collection)

Tests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, FastCGI, FPM and the Apache module (tests/sapitest-rpm.sh), in fresh containers of this release.
