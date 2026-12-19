# Sources

Every source file used to build the packages of php-repos.clouding.io. The build scripts take them from here: see [`build/`](../build/).

| directory | contents |
|---|---|
| [`apt/<source>/`](apt/) | **Our** Debian/Ubuntu source packages exactly as published: `.dsc`, upstream tarball(s), `debian.tar`. One directory per source package: PHP 4.4 – 8.5, `php-defaults`, the rebuilt libraries (curl, pcre3, openssl, libsodium, libzip, argon2, lmdb, libffi) and the private libraries (`php-cldn-*`). |
| [`sury/<package>/`](sury/) | Ondřej Surý's source packages (Ubuntu 22.04 uploads of deb.sury.org) that every Debian/Ubuntu PHP rebuild started from: `.dsc`, upstream tarball, `debian.tar`. |
| [`ubuntu-focal/`](ubuntu-focal/) | Ubuntu 20.04's zlib 1.2.11 and SQLite 3.31.1 source packages, built as private static copies for releases whose own are too old. |
| [`rpm/remi/`](rpm/remi/) | Remi Collet's source RPMs that every EL/Fedora rebuild started from: PHP, SCL metapackages, icu69, gd-last, oniguruma5php, libsodium-last, PECL/PEAR. |
| [`apt-pecl/<release>/`](apt-pecl/) | **Our** PECL source packages exactly as published, per release we build: `.dsc` and `debian.tar` (the upstream tarball is Sury's, in `pecl/sury/`). Also the private libraries `php-cldn-<lib>` and `dh-php`. |
| [`pecl/sury/`](pecl/sury/) | Ondřej Surý's PECL source packages (Ubuntu 22.04 uploads) that every Debian/Ubuntu PECL rebuild started from, and `dh-php`. |
| [`pecl/debian12/`](pecl/debian12/) | Debian 12 source packages of the private libraries `php-cldn-<lib>` (libmemcached, librdkafka, libssh2, gearmand, vips, ...). Debian's `librabbitmq_0.11.0-1+deb12u3.debian.tar.xz` is not kept here (get it from the Debian archive); its patches are in our `php-cldn-rabbitmq` source packages in `apt-pecl/`. |
| [`pecl/tools/`](pecl/tools/) | Build-only tools for the oldest releases (GCC 9.5 and its libraries, CMake): used in build containers, never published. |
| [`rpm/remi-pecl/`](rpm/remi-pecl/) | Remi Collet's PECL extension source RPMs that every EL/Fedora PECL rebuild started from. |
| [`rpm/other/`](rpm/other/) | Other distributions' source RPMs we rebuilt (EPEL 7 argon2, EL9 pcre, Fedora 44 libzip), and the EL7 sources of EL6's build-only tools (m4, autoconf, automake, patch, cmake3). |
| [`rpm/almalinux8-patched/`](rpm/almalinux8-patched/) | AlmaLinux 8 sources of OpenSSL, libxml2, libxslt, curl, libpq, zlib, SQLite, libffi, libsodium and GMP, with AlmaLinux's patches applied. These are the private `phpXY-cldn-libs` libraries. |
| [`rpm/buildtools/`](rpm/buildtools/) | AlmaLinux 10's Autoconf 2.71 and its signing key: used in the build container for Fedora PHP 5.6 only, never published. |

Our EL/Fedora source RPMs (`*.cldnN.src.rpm`) are Remi's source RPMs plus the spec and patch changes documented in `el/` and `fedora/`. They are published at php-repos.clouding.io (`SRPMS/`).

The built packages are attached to this repository's releases: one release per PHP version, one archive per distribution.

The [Enterprise Linux 9 source receipts](rpm/el9-clouding-sources.tsv) record the published Clouding source RPM sizes and SHA-256 checksums. The [Remi mirror receipts](rpm/remi/el9-mirrors.tsv) map the Enterprise Linux 9 binary source references to the signed upstream files.

The [Enterprise Linux 10 source receipts](rpm/el10-clouding-sources.tsv) record the published Clouding source RPM sizes and SHA-256 checksums. The [Remi mirror receipts](rpm/remi/el10-mirrors.tsv) map the Enterprise Linux 10 binary source references to the signed upstream files.

The [Enterprise Linux 8 source receipts](rpm/el8-clouding-sources.tsv) record the published Clouding source RPM sizes and SHA-256 checksums. The [Remi mirror receipts](rpm/remi/el8-mirrors.tsv) map the Enterprise Linux 8 binary source references to the signed upstream files.
