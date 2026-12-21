# Ubuntu 14.04 LTS (Trusty)

- Built from Sury's Ubuntu 22.04 source packages on trusty itself: GCC 4.8, glibc 2.19, Apache httpd 2.4, no systemd (debhelper compat 9).
- PHP ≥ 8.4:
  - private libxml2 2.9.10, libcurl 7.68 and libpq 12.22 (`php-cldn-*`, Ubuntu focal sources), plus ICU 66.1 for PHP 8.5;
  - two GCC 4.8 patches;
  - opcache without the JIT on PHP 8.4, whose IR JIT crashes the non-CLI SAPIs when built by GCC 4.8.
- Newer libraries (OpenSSL 1.1, libsodium, argon2, PCRE2, libzip, libgd, tidy, webp) are rebuilt by us in [`deps/`](deps/).
- PHP 4.4 is available too.

| PHP | published version | built |
|---|---|---|
| [4.4](php4.4/) | `4.4.9-1+ubuntu14.04.1+cldn8` | ours |
| [5.6](php5.6/) | `5.6.40-109+ubuntu14.04.1+cldn2` | ours |
| [7.0](php7.0/) | `7.0.33-97+ubuntu14.04.1+cldn2` | ours |
| [7.1](php7.1/) | `7.1.33-85+ubuntu14.04.1+cldn2` | ours |
| [7.2](php7.2/) | `7.2.34-70+ubuntu14.04.1+cldn2` | ours |
| [7.3](php7.3/) | `7.3.33-41+ubuntu14.04.1+cldn2` | ours |
| [7.4](php7.4/) | `1:7.4.33-37+ubuntu14.04.1+cldn2` | ours |
| [8.0](php8.0/) | `1:8.0.30-31+ubuntu14.04.1+cldn2` | ours |
| [8.1](php8.1/) | `8.1.34-14+ubuntu14.04.1+cldn2` | ours |
| [8.2](php8.2/) | `8.2.37-1+ubuntu14.04.1+cldn1` | ours |
| [8.3](php8.3/) | `8.3.38-1+ubuntu14.04.1+cldn1` | ours |
| [8.4](php8.4/) | `8.4.29-1+ubuntu14.04.1+cldn1` | ours |
| [8.5](php8.5/) | `8.5.14-1+ubuntu14.04.1+cldn1` | ours |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).
