# PHP 4.4 for Ubuntu 14.04 LTS (Trusty)

Published version: `4.4.9-1+ubuntu14.04.1+cldn9`

```
deb http://php-repos.clouding.io/ubuntu trusty php4.4 deps
```

## Source

PHP 4.4.9, from the Debian php4 source package (see the changelog below).

Our source package, as published (all its files are in [`sources/apt/php4-cldn/`](../../../sources/apt/php4-cldn/)):

```
2c9f90e16dcbacde19c58330343e3e116df60fd86cb9655531546b5d9bc10620  php4-cldn_4.4.9-1+ubuntu14.04.1+cldn9.dsc
2ac502d56ba3360fa4ea2e5c53ea6e35b6367a5654161f9aeec86a549b1656c2  php4-cldn_4.4.9.orig.tar.bz2
32da5766d4640e2dc976f21e6d99e3bc882cd11ac43fae1d01f719eb126a4fb5  php4-cldn_4.4.9-1+ubuntu14.04.1+cldn9.debian.tar.gz
```

Our complete `debian/` directory is in [`debian/`](debian/) (patches not applied: `debian/patches/series` lists them in order).

## What we changed, exactly

Our changelog entries. Each one names every change and the reason for it:

```
php4-cldn (4.4.9-1+ubuntu14.04.1+cldn9) trusty; urgency=medium

  * Initialise the MySQL client library at module start and release it at
    shutdown only when PHP initialised it (088). Fixes the crash of the
    Apache parent process on graceful reload and stop.
  * Save and restore Zend executor garbage and operator state around
    overloaded property and method callbacks and evaluate overloaded switch
    expressions once in ZEND_CASE (089). Fixes use-after-free when an
    overloaded callback runs a nested execute().
  * Initialise the temporary result zval before the loop in
    overload_set_property (090).
  * Restart Apache once on configure when running (configtest-guarded),
    fixing pre-cldn9 reload crashes and fresh-enable single-pass reload.

 -- clouding.io build <soporte@clouding.io>  Tue, 22 Dec 2026 19:22:14 +0000

php4-cldn (4.4.9-1+ubuntu14.04.1+cldn8) trusty; urgency=medium

  * apache2handler: per-directory settings (php_value, php_flag,
    php_admin_value, php_admin_flag) never outlive the request or the
    Apache include that applied them (patch 087). An include from a
    directory with "php_flag engine off" could leave PHP switched off for
    later includes and for the next request of the same Apache process,
    which were then sent as plain text.

 -- clouding.io build <soporte@clouding.io>  Mon, 21 Dec 2026 09:32:06 +0000

php4-cldn (4.4.9-1+ubuntu14.04.1+cldn7) trusty; urgency=medium

  * apache2handler: never start a PHP request inside a running one
    (CVE-2026-151113, patch 085).
  * apache2handler: stop the request after a bailout in an Apache include
    (CVE-2026-150630, patch 086).

 -- clouding.io build <soporte@clouding.io>  Mon, 21 Dec 2026 00:21:52 +0000

php4-cldn (4.4.9-1+ubuntu14.04.1+cldn6) trusty; urgency=medium

  * Apply the cumulative POSIX shell escaping fix for CVE-2026-128988.

 -- clouding.io build <soporte@clouding.io>  Fri, 18 Dec 2026 14:15:56 +0000

php4-cldn (4.4.9-1+ubuntu14.04.1+cldn5) trusty; urgency=medium

  * Apply the cumulative session file-write protection for CVE-2026-126714.

 -- clouding.io <soporte@clouding.io>  Fri, 20 Nov 2026 00:00:00 +0000

php4-cldn (4.4.9-1+ubuntu14.04.1+cldn4) trusty; urgency=medium

  * PHP 4.4.9 under /opt/php4-cldn for Ubuntu 14.04 (php-repos.clouding.io), split
    packages: common, cli, cgi, dev, mysql, gd, curl, mcrypt, mhash and
    libapache2-mod-php4-cldn; php4-cldn is the metapackage.
  * 080: php2shell (CVE-2026-109618, CVE-2026-109619) mitigation backport.
  * 081: apache2handler built against Apache 2.4; 082: OpenSSL 1.0.1 typed LHASH.
  * rebuild of 4.4.9-1+ubuntu14.04.1+cldn3: maintainer address
    soporte@clouding.io; the extensions for the Apache module are collected from
    the apache2 build tree by debian/cldn/build-split.sh (scripted); Debian source
    package for the published binaries.

 -- clouding.io <soporte@clouding.io>  Sun, 25 Oct 2026 05:00:00 +0200
```

Patches in `debian/patches/series`:

- [`080-php2shell-CVE-2026-109618-109619.patch`](debian/patches/080-php2shell-CVE-2026-109618-109619.patch)
- [`081-apache-2.4.patch`](debian/patches/081-apache-2.4.patch)
- [`082-openssl-1.0-trusty.patch`](debian/patches/082-openssl-1.0-trusty.patch)
- [`083-session-file-write.patch`](debian/patches/083-session-file-write.patch)
- [`084-shell-escaping-posix.patch`](debian/patches/084-shell-escaping-posix.patch)
- [`085-apache2handler-defer-nested-request-CVE-2026-151113.patch`](debian/patches/085-apache2handler-defer-nested-request-CVE-2026-151113.patch)
- [`086-apache2handler-include-bailout-CVE-2026-150630.patch`](debian/patches/086-apache2handler-include-bailout-CVE-2026-150630.patch)
- [`087-apache2handler-restore-per-directory-ini.patch`](debian/patches/087-apache2handler-restore-per-directory-ini.patch)
- [`088-mysql-client-library-init.patch`](debian/patches/088-mysql-client-library-init.patch)
- [`089-zend-overload-eg-and-switch.patch`](debian/patches/089-zend-overload-eg-and-switch.patch)
- [`090-overload-set-property-init-result.patch`](debian/patches/090-overload-set-property-init-result.patch)

## Shared libraries

What each binary package links against, from its `Depends` field (generated by `dpkg-shlibdeps` from the real ELF dependencies of the built files):

- **from the release**: the distribution's own library packages, unchanged;
- **rebuilt by us**: newer library packages from this suite's `deps` component, documented in [`../deps/`](../deps/);
- **private copy**: `php-cldn-*` packages, installed under `/usr/lib/php-cldn/<library>` and found only through these packages' RPATH. They are not registered with the dynamic linker and do not replace the release's own library.

| binary package | from the release | rebuilt by us (`deps` component) | private copy (`php-cldn-*`) |
|---|---|---|---|
| `libapache2-mod-php4-cldn` | libssl1.0.0 | - | - |
| `php4-cldn` | - | - | - |
| `php4-cldn-cgi` | libssl1.0.0<br>libbz2-1.0 | - | - |
| `php4-cldn-cli` | libssl1.0.0<br>libbz2-1.0 | - | - |
| `php4-cldn-common` | libc6 (>= 2.15) | - | - |
| `php4-cldn-curl` | libcurl3 | - | - |
| `php4-cldn-dev` | - | - | - |
| `php4-cldn-gd` | libjpeg8<br>libpng12-0<br>libxpm4 | - | - |
| `php4-cldn-mcrypt` | libmcrypt4 | - | - |
| `php4-cldn-mhash` | libmhash2 | - | - |
| `php4-cldn-mysql` | libmysqlclient18 | - | - |

A library that appears in no column is compiled into PHP itself: PHP's bundled copies (for example PCRE, GD, zip) or a *private static* copy (zlib, SQLite), as the changelog above says for this release.

## How to rebuild

With Docker, from the root of this repository:

```sh
build/debian/fetch-inputs.sh trusty php4.4     # prepares work/: Sury's source, the deps packages, private libraries, static sources
docker run --rm -v "$PWD/work:/work" ubuntu:14.04 /work/build-distro.sh 14.04 4 php4.4
cat work/out/trusty/php4.4/build.exit           # 0 = success; packages in work/out/trusty/php4.4/packages/
```

To fix a new issue: put the new patch in `work/src/php4.4/` as described in [`build/README.md`](../../../build/README.md#fixing-a-new-issue), rebuild, test, publish.

## How it was tested

- in a fresh `ubuntu:14.04` container: every binary package installed, then [`tests/modtest.php`](../../../tests/modtest.php) run under CLI, CGI, FastCGI (`php-cgi -b`), PHP-FPM and mod_php (Apache); every extension is loaded and used;
- the website upgrade script for this release and version, in a fresh container: nothing installed, upgrade, second run "already up to date", installed version from php-repos.clouding.io, refusal on another release ([`tests/`](../../../tests/)).
