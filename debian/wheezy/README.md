# Debian 7 (Wheezy)

- Built natively on wheezy (glibc 2.13, GCC 4.7, Apache httpd 2.2), the oldest base: the same packages are published for [Ubuntu 12.04 precise](../../ubuntu/precise/). Every PHP version from 4.4 to 8.5 builds and passes all tests.
- What this release needed, all documented in each changelog:
  - **private libraries** (`php-cldn-*`, RPATH only): ICU 57.1 (Debian stretch), libxml2 2.9.10, libcurl 7.68, libpq 12.22 and libxslt 1.1.34 (Ubuntu focal);
  - **rebuilt deps**: OpenSSL 1.1.1w, libsodium 1.0.17, libzip 1.1.2, LMDB 0.9.18, libffi 3.2.1, argon2;
  - **PHP's own copies**: GD, zip and PCRE, because wheezy's are too old;
  - **mod_php for Apache httpd 2.2**: the same patch as on EL6, because PHP ≥ 8.4 requires 2.4;
  - **opcache**: built without the JIT on PHP ≥ 8.4;
  - **compiler**: `hardening=+all,-pie` on PHP ≥ 7.4;
  - **telemetry**: built without Sury's DNS telemetry (no `telemetry.sury.org` queries).
- The APT line needs `[arch=amd64]`.

| PHP | published version | built |
|---|---|---|
| [4.4](php4.4/) | `4.4.9-1+debian7.1+cldn5` | ours |
| [5.6](php5.6/) | `5.6.40-109+debian7.1+cldn1` | ours |
| [7.0](php7.0/) | `7.0.33-97+debian7.1+cldn1` | ours |
| [7.1](php7.1/) | `7.1.33-85+debian7.1+cldn1` | ours |
| [7.2](php7.2/) | `7.2.34-70+debian7.1+cldn1` | ours |
| [7.3](php7.3/) | `7.3.33-41+debian7.1+cldn1` | ours |
| [7.4](php7.4/) | `1:7.4.33-37+debian7.1+cldn1` | ours |
| [8.0](php8.0/) | `1:8.0.30-31+debian7.1+cldn1` | ours |
| [8.1](php8.1/) | `8.1.34-14+debian7.1+cldn1` | ours |
| [8.2](php8.2/) | `8.2.36-2+debian7.1+cldn1` | ours |
| [8.3](php8.3/) | `8.3.37-2+debian7.1+cldn1` | ours |
| [8.4](php8.4/) | `8.4.28-2+debian7.1+cldn1` | ours |
| [8.5](php8.5/) | `8.5.13-2+debian7.1+cldn1` | ours |

Rebuilt dependencies: [`deps/`](deps/).

PECL extensions: [`pecl/`](pecl/).
