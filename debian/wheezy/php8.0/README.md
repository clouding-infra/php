# PHP 8.0 for Debian 7 (Wheezy)

Published version: `1:8.0.30-31+debian7.1+cldn4`

```
deb [arch=amd64] http://php-repos.clouding.io/debian wheezy php8.0 deps
```

The same source and binary packages are also published, unchanged, for [Ubuntu 12.04 LTS (Precise)](../../../ubuntu/precise/php8.0/).

## Source

Ondřej Surý's source package `php8.0 8.0.30-31+ubuntu22.04.1+deb.sury.org+1` is the packaging base. The difference in `debian/` is in [`CHANGES-vs-sury.diff`](CHANGES-vs-sury.diff) (changelog excluded). The base source is kept in [`sources/sury/php8.0/`](../../../sources/sury/php8.0/).

Our source package, as published (all its files are in [`sources/apt/php8.0/`](../../../sources/apt/php8.0/)):

```
80e92952b895ce23e83cb10a7ea8b34d64c4172450eb60ae67386b49e6fd802c  php8.0_8.0.30-31+debian7.1+cldn4.dsc
216ab305737a5d392107112d618a755dc5df42058226f1670e9db90e77d777d9  php8.0_8.0.30.orig.tar.xz
56dc9225ba212197b3b6d67f9cb8e668c39ee93a06cd5dc386155b18e1bbb577  php8.0_8.0.30-31+debian7.1+cldn4.debian.tar.gz
```

Our complete `debian/` directory is in [`debian/`](debian/) (patches not applied: `debian/patches/series` lists them in order).

## What we changed, exactly

Our changelog entries. Each one names every change and the reason for it:

```
php8.0 (1:8.0.30-31+debian7.1+cldn4) wheezy; urgency=medium

  * Backport the signed Trusty Firebird shutdown cycle guard, NODELETE
    and SIGTERM/SIGINT handler preservation.

 -- clouding.io <soporte@clouding.io>  Mon, 28 Dec 2026 03:01:30 +0000

php8.0 (1:8.0.30-31+debian7.1+cldn3) wheezy; urgency=medium

  * Backport upstream fix for GH-20726 (pdo_odbc NULL credentials under
    unixODBC connection pooling).

 -- clouding.io <soporte@clouding.io>  Wed, 23 Dec 2026 15:12:43 +0000

php8.0 (1:8.0.30-31+debian7.1+cldn2) wheezy; urgency=medium

  * Apply the cumulative PHP security fixes of 17 December 2026.

 -- Clouding PHP Packages <soporte@clouding.io>  Sun, 20 Dec 2026 01:34:31 +0000

php8.0 (1:8.0.30-31+debian7.1+cldn1) wheezy; urgency=low

  * Rebuild of Sury 1:8.0.30-31+ubuntu22.04.1+deb.sury.org+1 for Debian
    7 wheezy (also used for Ubuntu 12.04 precise) (php-
    repos.clouding.io). Debian 7 wheezy build-env: PHP's bundled PCRE
    and GD (wheezy's libpcre3 8.30 / libgd2 2.0.36 are older than Sury's
    packaging needs); libtidy 0.99; private ICU 57.1, libxml2 2.9.10,
    libcurl 7.68 (php-cldn-* packages: ICU from Debian stretch,
    libxml2/curl from Ubuntu focal; used only by these packages through
    their RPATH); hardening=+all,-pie (GCC 4.7 keeps PIE code generation
    when -fPIC follows -fPIE: shared modules failed to link); Also for
    Ubuntu 12.04 precise: no systemd dependency;
    libxml2/libedit2/libacl1 minimum versions set to precise's (all
    symbols present there). Apache httpd 2.2: mod_php built with
    wheezy's apxs2, module files in mods-available (2.2 access syntax),
    enabled with a2enmod on first install as wheezy's libapache2-mod-
    php5. Built without Sury's DNS telemetry (no telemetry.sury.org
    queries): secure-DNS-telemetry patch not applied. Build-env: libpq-
    dev version constraint relaxed to the release's libpq when it is <
    10 (xenial PHP >= 8.4: official PostgreSQL PGDG libpq 13 instead);
    C++11 for ICU on old GCC; -D__NO_STRING_INLINES on old glibc;
    odbc.pc for old unixODBC; private static zlib 1.2.11 when system
    zlib < 1.2.11; private static SQLite 3.31.1 when system SQLite <
    3.13; no pdo_firebird when Firebird < 3.0. Rebuild cldn1:
    maintainer/changelog address soporte@clouding.io.

 -- clouding.io build <soporte@clouding.io>  Sat, 21 Nov 2026 02:29:12 +0000
```

Patches we added to `debian/patches/series`:

- [`0200-Fix-GHSA-8w5p-3fr7-83xp-GHSA-m3cg-vcm6-v2vc-multibyt.patch`](debian/patches/0200-Fix-GHSA-8w5p-3fr7-83xp-GHSA-m3cg-vcm6-v2vc-multibyt.patch)
- [`0208-Fix-GHSA-6mvj-rw88-vq2q-defer-Apache-ErrorDocument-r.patch`](debian/patches/0208-Fix-GHSA-6mvj-rw88-vq2q-defer-Apache-ErrorDocument-r.patch)
- [`0209-Fix-GHSA-q3c8-9r63-7m6r-stop-Apache-request-after-in.patch`](debian/patches/0209-Fix-GHSA-q3c8-9r63-7m6r-stop-Apache-request-after-in.patch)
- [`0211-Fix-GHSA-2pc2-jj6q-5rph-SQL-injection-with-gb18030-i.patch`](debian/patches/0211-Fix-GHSA-2pc2-jj6q-5rph-SQL-injection-with-gb18030-i.patch)
- [`0213-Fix-GH-16393-Assertion-failure-in-ext-opcache-jit-ze.patch`](debian/patches/0213-Fix-GH-16393-Assertion-failure-in-ext-opcache-jit-ze.patch)
- [`0214-JIT-Reset-func-infos-left-by-a-killed-compile.patch`](debian/patches/0214-JIT-Reset-func-infos-left-by-a-killed-compile.patch)
- [`gh20726-pdo-odbc-null-creds-8.0-8.3.patch`](debian/patches/gh20726-pdo-odbc-null-creds-8.0-8.3.patch)
- [`cldn-firebird-shutdown-signal-cycle-and-nodelete.patch`](debian/patches/cldn-firebird-shutdown-signal-cycle-and-nodelete.patch)
- [`cldn-firebird-preserve-shutdown-sigactions.patch`](debian/patches/cldn-firebird-preserve-shutdown-sigactions.patch)

Patches of Sury's series we do not apply:

- `0099-Add-minimal-privacy-preserving-secure-DNS-telemetry-.patch`
- `0164-Add-support-for-more-text-payload-to-send-CVE-number.patch`

## Shared libraries

What each binary package links against, from its `Depends` field (generated by `dpkg-shlibdeps` from the real ELF dependencies of the built files):

- **from the release**: the distribution's own library packages, unchanged;
- **rebuilt by us**: newer library packages from this suite's `deps` component, documented in [`../deps/`](../deps/);
- **private copy**: `php-cldn-*` packages, installed under `/usr/lib/php-cldn/<library>` and found only through these packages' RPATH. They are not registered with the dynamic linker and do not replace the release's own library.

| binary package | from the release | rebuilt by us (`deps` component) | private copy (`php-cldn-*`) |
|---|---|---|---|
| `libapache2-mod-php8.0` | libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `libphp8.0-embed` | libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0` | - | - | - |
| `php8.0-bcmath` | libc6 (>= 2.4) | - | - |
| `php8.0-bz2` | libbz2-1.0<br>libc6 (>= 2.2.5) | - | - |
| `php8.0-cgi` | libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-cli` | libedit2 (>= 2.11-20080614-3)<br>libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-common` | libc6 (>= 2.11) | libffi6 (>= 3.0.10~rc8)<br>libssl1.1 (>= 1.1.0) | - |
| `php8.0-curl` | libc6 (>= 2.4) | - | php-cldn-curl (>= 7.68.0-1ubuntu2.25+debian7.1+cldn1) |
| `php8.0-dba` | libc6 (>= 2.4)<br>libdb5.1<br>libqdbm14 (>= 1.8.74) | liblmdb0 (>= 0.9.7) | - |
| `php8.0-dev` | libssl-dev<br>libtool | - | - |
| `php8.0-enchant` | libc6 (>= 2.2.5)<br>libenchant1c2a (>= 1.6) | - | - |
| `php8.0-fpm` | libacl1 (>= 2.2.51-5)<br>libapparmor1 (>= 2.7.0~beta1+bzr1772)<br>libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-gd` | libc6 (>= 2.11)<br>libfreetype6 (>= 2.2.1)<br>libjpeg8 (>= 8c)<br>libpng12-0 (>= 1.2.13-4)<br>libx11-6<br>libxpm4 | - | - |
| `php8.0-gmp` | libc6 (>= 2.2.5)<br>libgmp10 | - | - |
| `php8.0-imap` | libc-client2007e<br>libc6 (>= 2.4)<br>libcomerr2 (>= 1.01)<br>libgssapi-krb5-2 (>= 1.6.dfsg.2)<br>libk5crypto3 (>= 1.6.dfsg.2)<br>libkrb5-3 (>= 1.6.dfsg.2)<br>libpam0g (>= 0.99.7.1) | libssl1.1 (>= 1.1.0) | - |
| `php8.0-interbase` | libc6 (>= 2.4)<br>libfbclient2 (>= 2.5.0.25784~ReleaseCandidate1.ds2) | - | - |
| `php8.0-intl` | libc6 (>= 2.4)<br>libgcc1 (>= 1:4.1.1)<br>libstdc++6 (>= 4.1.1) | - | php-cldn-icu (>= 57.1-6+deb9u5+debian7.1+cldn1) |
| `php8.0-ldap` | libc6 (>= 2.4)<br>libldap-2.4-2 (>= 2.4.7)<br>libsasl2-2 (>= 2.1.24) | - | - |
| `php8.0-litespeed` | libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-mbstring` | libc6 (>= 2.4)<br>libonig2 (>= 5.2.0) | - | - |
| `php8.0-mysql` | libc6 (>= 2.4) | - | - |
| `php8.0-odbc` | libc6 (>= 2.4)<br>libodbc1 (>= 2.2.11)  or  unixodbc (>= 2.2.11) | - | - |
| `php8.0-opcache` | libc6 (>= 2.11) | - | - |
| `php8.0-pgsql` | libc6 (>= 2.4)<br>libpq5 (>= 9.1~) | - | - |
| `php8.0-phpdbg` | libc6 (>= 2.11) | libargon2-0 (>= 0~20160406~)<br>libsodium23 (>= 1.0.14)<br>libssl1.1 (>= 1.1.0) | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-pspell` | libaspell15 (>= 0.60.7~20110707)<br>libc6 (>= 2.4) | - | - |
| `php8.0-readline` | libc6 (>= 2.2.5)<br>libedit2 (>= 2.11-20080614-1)<br>libtinfo5 | - | - |
| `php8.0-snmp` | libc6 (>= 2.4)<br>libsnmp15 (>= 5.4.3~dfsg) | - | - |
| `php8.0-soap` | libc6 (>= 2.4) | - | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-sqlite3` | libc6 (>= 2.4)<br>libsqlite3-0 (>= 3.7.4) | - | - |
| `php8.0-sybase` | libc6 (>= 2.4)<br>libsybdb5 (>= 0.63) | - | - |
| `php8.0-tidy` | libc6 (>= 2.2.5)<br>libtidy-0.99-0 | - | - |
| `php8.0-xml` | libc6 (>= 2.4)<br>libxslt1.1 (>= 1.1.25) | - | php-cldn-libxml2 (>= 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) |
| `php8.0-xsl` | - | - | - |
| `php8.0-zip` | libc6 (>= 2.4) | libzip4 (>= 1.0) | - |

A library that appears in no column is compiled into PHP itself: PHP's bundled copies (for example PCRE, GD, zip) or a *private static* copy (zlib, SQLite), as the changelog above says for this release.

## How to rebuild

With Docker, from the root of this repository:

```sh
build/debian/fetch-inputs.sh wheezy php8.0     # prepares work/: Sury's source, the deps packages, private libraries, static sources
docker run --rm -v "$PWD/work:/work" debian/eol:wheezy /work/build-wheezy.sh debian7 4 php8.0
cat work/out/wheezy/php8.0/build.exit           # 0 = success; packages in work/out/wheezy/php8.0/packages/
```

To fix a new issue: put the new patch in `work/src/php8.0/` as described in [`build/README.md`](../../../build/README.md#fixing-a-new-issue), rebuild, test, publish.

## How it was tested

- in a fresh `debian/eol:wheezy` container and in the containers of ubuntu:12.04: every binary package installed, then [`tests/modtest.php`](../../../tests/modtest.php) run under CLI, CGI, FastCGI (`php-cgi -b`), PHP-FPM and mod_php (Apache); every extension is loaded and used;
- the website upgrade script for this release and version, in a fresh container: nothing installed, upgrade, second run "already up to date", installed version from php-repos.clouding.io, refusal on another release ([`tests/`](../../../tests/)).
