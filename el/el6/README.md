# CentOS / RHEL 6

- Every PHP version is rebuilt by us from Remi's source RPMs, because Remi no longer builds for EL6. They are built with devtoolset-9 GCC against EL6's archived repositories.
- Remi's icu69, gd-last, oniguruma5php, libsodium-last and libzip, and EPEL 7's argon2, are rebuilt for EL6 in [`deps/`](deps/).
- PHP ≥ 7.4 uses private copies (`phpXY-cldn-libs`, AlmaLinux 8 sources) of OpenSSL 1.1, libxml2, libxslt, libcurl, libpq, zlib and SQLite.
- PHP ≥ 8.4 has Apache httpd 2.2 support restored. php-fpm runs as a SysV service.

| PHP | published version | built |
|---|---|---|
| [5.6](php5.6/) | `5.6.40-47.1.el6.cldn2` | ours |
| [7.0](php7.0/) | `7.0.33-47.1.el6.cldn2` | ours |
| [7.1](php7.1/) | `7.1.33-34.1.el6.cldn2` | ours |
| [7.2](php7.2/) | `7.2.34-32.1.el6.cldn1` | ours |
| [7.3](php7.3/) | `7.3.33-25.1.el6.cldn1` | ours |
| [7.4](php7.4/) | `7.4.33-32.1.el6.cldn1` | ours |
| [8.0](php8.0/) | `8.0.30-22.1.el6.cldn1` | ours |
| [8.1](php8.1/) | `8.1.34-7.1.el6.cldn1` | ours |
| [8.2](php8.2/) | `8.2.36-1.1.el6.cldn1` | ours |
| [8.3](php8.3/) | `8.3.37-1.1.el6.cldn1` | ours |
| [8.4](php8.4/) | `8.4.28-1.1.el6.cldn1` | ours |
| [8.5](php8.5/) | `8.5.13-1.1.el6.cldn1` | ours |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).
