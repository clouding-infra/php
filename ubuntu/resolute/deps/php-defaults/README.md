# php-defaults 101~+ubuntu26.04.1+cldn2 for Ubuntu 26.04 LTS (Resolute)

Rebuilt by us, published in the `deps` component of resolute. Binary packages: `libapache2-mod-php`, `libphp-embed`, `php`, `php-all-dev`, `php-bcmath`, `php-bz2`, `php-cgi`, `php-cli`, `php-common`, `php-curl`, `php-dev`, `php-enchant`, `php-fpm`, `php-gd`, `php-gmp`, `php-interbase`, `php-intl`, `php-json`, `php-ldap`, `php-litespeed`, `php-mbstring`, `php-mysql`, `php-odbc`, `php-pgsql`, `php-phpdbg`, `php-readline`, `php-snmp`, `php-soap`, `php-sqlite3`, `php-sybase`, `php-tidy`, `php-xml`, `php-zip`.

## What we changed, exactly

```
php-defaults (101~+ubuntu26.04.1+cldn2) resolute; urgency=medium

  * Rebuild of Sury 101~+ubuntu22.04.1+deb.sury.org+1 for Ubuntu 26.04
    resolute (php-repos.clouding.io). Build-env: libpq-dev version
    constraint relaxed to the release's libpq when it is < 10 (xenial
    PHP >= 8.4: official PostgreSQL PGDG libpq 13 instead); C++11 for
    ICU on old GCC; -D__NO_STRING_INLINES on old glibc; odbc.pc for old
    unixODBC; private static zlib 1.2.11 when system zlib < 1.2.11;
    private static SQLite 3.31.1 when system SQLite < 3.13; no
    pdo_firebird when Firebird < 3.0. Rebuild cldn2:
    maintainer/changelog address soporte@clouding.io.

 -- clouding.io build <soporte@clouding.io>  Sat, 24 Oct 2026 14:44:25 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).
