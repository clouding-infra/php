# CentOS / RHEL 7

- Every PHP version is rebuilt by us from Remi's source RPMs. PHP 5.6 – 7.3 gain the php2shell patch. PHP ≥ 7.4 is built with devtoolset-11 GCC and ICU 73, and PHP ≥ 8.2 also uses OpenSSL 1.1.1 from EPEL `openssl11`.
- PHP 8.4 and 8.5 use private libxml2 2.9.7, libxslt 1.1.32 and libcurl 7.61.1 (`phpXY-cldn-libs`), a static zlib 1.2.11, and symbol-isolated SQLite.

| PHP | published version | built |
|---|---|---|
| [5.6](php5.6/) | `5.6.40-47.1.el7.cldn3` | ours |
| [7.0](php7.0/) | `7.0.33-47.1.el7.cldn3` | ours |
| [7.1](php7.1/) | `7.1.33-34.1.el7.cldn3` | ours |
| [7.2](php7.2/) | `7.2.34-32.1.el7.cldn1` | ours |
| [7.3](php7.3/) | `7.3.33-25.1.el7.cldn1` | ours |
| [7.4](php7.4/) | `7.4.33-32.1.el7.cldn1` | ours |
| [8.0](php8.0/) | `8.0.30-22.1.el7.cldn1` | ours |
| [8.1](php8.1/) | `8.1.34-7.1.el7.cldn1` | ours |
| [8.2](php8.2/) | `8.2.36-1.1.el7.cldn1` | ours |
| [8.3](php8.3/) | `8.3.37-1.1.el7.cldn1` | ours |
| [8.4](php8.4/) | `8.4.28-1.1.el7.cldn1` | ours |
| [8.5](php8.5/) | `8.5.13-1.1.el7.cldn1` | ours |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).
