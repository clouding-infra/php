# PECL extensions: RHEL 8 / AlmaLinux 8 / Rocky 8

Rebuilt from Remi Collet's PECL source RPMs (`sources/rpm/remi-pecl`, the version Remi builds for each PHP collection), or repackaged with updated RPM header metadata (`.remi+cldn1`), for every PHP version we publish.

Install: `yum`/`dnf install phpXY-php-pecl-<extension>` from the php-repos.clouding.io repository of this release.

| Package | Version-release | PHP versions |
|---|---|---|
| [php-iliaal-statgrab](php-iliaal-statgrab/) | 2.3.2-1.1.el8.cldn1 | 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-mariadb-mysqlnd-ed25519](php-mariadb-mysqlnd-ed25519/) | 1.0.2-1.1.el8.cldn1 | 8.1 |
| [php-mariadb-mysqlnd-parsec](php-mariadb-mysqlnd-parsec/) | 1.0.1-1.1.el8.cldn1 | 8.1 |
| [php-noisebynorthwest-php-spx](php-noisebynorthwest-php-spx/) | 0.4.22-1.1.el8.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-cassandra](php-pecl-cassandra/) | 1.3.2-13.el8.remi+cldn1 | 8.5 |
| [php-pecl-env](php-pecl-env/) | 0.2.1-14.1.el8.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-graphdat](php-pecl-graphdat/) | 1.0.4-4.1.el8.cldn1 | 5.6 |
| [php-pecl-interbase](php-pecl-interbase/) | 1.0.0~DEV.20190523-5.1.el8.cldn1 | 7.4 |
| [php-pecl-mogilefs](php-pecl-mogilefs/) | 0.9.2-2.1.el8.cldn1<br>0.9.3.1-11.1.el8.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4 |
| [php-pecl-molten](php-pecl-molten/) | 0.1.2~beta-5.1.el8.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3 |
| [php-pecl-mysqlnd-krb](php-pecl-mysqlnd-krb/) | 1.0.0-2.1.el8.cldn1 | 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-pcsc](php-pecl-pcsc/) | 0.5.1-3.1.el8.cldn1 | 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-phpy](php-pecl-phpy/) | 1.0.11-1.1.el8.cldn1 | 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-ps](php-pecl-ps/) | 1.4.4-3.1.el8.cldn1 | 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-sdl](php-pecl-sdl/) | 2.7.0-2.el8.remi+cldn1<br>2.7.0-3.el8.remi+cldn1 | 8.4, 8.5 |
| [php-pecl-sdl-ttf](php-pecl-sdl-ttf/) | 0.3.0-1.el8.remi+cldn1 | 7.4 |
| [php-pecl-simple-kafka-client](php-pecl-simple-kafka-client/) | 0.1.4-4.el8.remi+cldn1<br>0.1.4-6.el8.remi+cldn1 | 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-skywalking](php-pecl-skywalking/) | 5.0.1-1.1.el8.cldn1<br>5.0.1-2.1.el8.cldn1<br>5.0.1-3.1.el8.cldn1 | 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4 |
| [php-pecl-translit](php-pecl-translit/) | 0.6.3-3.1.el8.cldn1 | 5.6 |
| [php-pecl-varnish](php-pecl-varnish/) | 1.2.6-1.1.el8.cldn1<br>1.2.6-2.1.el8.cldn1<br>1.2.6-3.1.el8.cldn1 | 5.6, 7.0, 7.1, 7.2, 7.3, 7.4, 8.0, 8.1, 8.2, 8.3, 8.4, 8.5 |
| [php-pecl-vld](php-pecl-vld/) | 0.14.0-3.1.el8.cldn1 | 5.6 |
| [php-pecl-weakreference-bc](php-pecl-weakreference-bc/) | 0.4.1-1.el8.remi+cldn1 | 7.4 |
| [php-phurple](php-phurple/) | 0.6.0-3.1.el8.cldn1 | 5.6 |

## Our changes (top changelog entry of our builds)

### php-iliaal-statgrab

- Link bundled vendor/libstatgrab without log4cplus and defer sg_init(1) to post-fork RINIT to fix php-fpm SIGTERM deadlock in futex_wait_queue

### php-mariadb-mysqlnd-ed25519

- Clear mysqlnd plugin registry pointer in MSHUTDOWN before dlclose to prevent SIGSEGV on Apache graceful reload

### php-mariadb-mysqlnd-parsec

- Clear mysqlnd plugin registry pointer in MSHUTDOWN before dlclose to prevent SIGSEGV on Apache graceful reload

### php-noisebynorthwest-php-spx

- Do not crash in spx_profiler_full_report_set_custom_metadata_str() when profiling is not started; free the earlier string.

### php-pecl-cassandra

- Link cassandra.so with -Wl,-Bsymbolic and version script to prevent PHP 8.5 ELF symbol collision with decimal/ds

### php-pecl-env

- Keep the full length of the values of env.file (PHP 7 and 8).

### php-pecl-graphdat

- Initialize timeNow with gettimeofday() before packing sample timestamp.

### php-pecl-interbase

- Apply N21 php74-pecl-interbase 4-patch v2 series (refcount, links, lifetime, array-decimal-v2)

### php-pecl-mogilefs

- Fix memory safety issues (F1 PHP 5 widths, F2-F7, M1-M5), HTTP status handling in put() string mode, and PHP 5.4 schemeless URL parsing.
- Correct the parameter types for PHP 7, memory errors in put() and the answer parser, and HTTP status handling in put() string mode.

### php-pecl-molten

- Fix function-table handler hooking, service_name UAF, argv overflow, es_request_record PHP 7.3 host, and memory/bounds faults.

### php-pecl-mysqlnd-krb

- Report a failed Kerberos login as a connection error and check the data of the server.

### php-pecl-pcsc

- Fix Zend resource UAF in scard_release_context, ref-zval handling in scard_connect, and hex buffer leak in scard_transmit

### php-pecl-phpy

- Link with -Wl,-z,nodelete and guard one-time Python init in MINIT/MSHUTDOWN for Apache SIGUSR1 reloads

### php-pecl-ps

- Fix ps_delete() use-after-free on PHP 7/8 (pecl-ps-1.4.4-fix-delete-uaf.patch)

### php-pecl-sdl

- Add string return type arginfo to SDL_*::__toString() methods for PHP 8.2-8.5

### php-pecl-sdl-ttf

- Rebuild and verify SDL_ttf against the PHP 7.4 SDL 2.4.0 ABI.

### php-pecl-simple-kafka-client

- Declare the incompatibility with rdkafka variants that register the same PHP constants.

### php-pecl-skywalking

- N21 SKYFIX: fix memory safety, bounds checks, leaks, JSON/UTF-8 escaping,
- thread-arg lifetime, and PHP 8.5 smart_string header compatibility
- (skywalking-5.0.1-memory.patch; supersedes skywalking-php85.patch)
- Gate sky_core_module_init to fpm-fcgi SAPI only
- (skywalking-5.0.1-fpm-only-init.patch) to prevent non-FPM dlclose SIGSEGV

### php-pecl-translit

- Fix PHP 5.6 out pointer initialization and conditional free/efree in translit.c

### php-pecl-varnish

- Fix buffer bounds, EOF/EINTR handling, and resource leaks in VarnishAdmin CLI client.
- Map PHP 8 scalar arginfo typehints to ZEND_ARG_INFO on PHP 5.

### php-pecl-vld

- Restore zend_compile_string and clear path_dump_file in RSHUTDOWN to fix recursive SIGSEGV on eval() in persistent SAPIs

### php-pecl-weakreference-bc

- Fix wr_store_track/wr_store_destroy SIGSEGV on freed object buckets and 64-bit handler key truncation

### php-phurple

- Link phurple.so with -Wl,-z,now,-z,nodelete to prevent dlclose SIGSEGV on Apache SIGUSR1

Tests: every package installed alone and loaded with tests/modtest.php, and all together under CLI, CGI, FastCGI, FPM and the Apache module, in fresh containers of this release.
