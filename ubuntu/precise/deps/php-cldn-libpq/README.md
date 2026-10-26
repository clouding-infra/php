# php-cldn-libpq 12.22-0ubuntu0.20.04.4+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-libpq`, `php-cldn-libpq-dev`.

## What we changed, exactly

```
php-cldn-libpq (12.22-0ubuntu0.20.04.4+debian7.1+cldn1) wheezy; urgency=low

  * Build for Debian 7 wheezy (also used for Ubuntu 12.04 precise): the
    same Ubuntu focal sources and packaging as 12.22-
    0ubuntu0.20.04.4+ubuntu14.04.1+cldn1 (trusty), for the php-
    repos.clouding.io PHP packages that need a newer library than wheezy
    has; private under /usr/lib/php-cldn, used only through their RPATH.

 -- clouding.io build <soporte@clouding.io>  Sun, 25 Oct 2026 20:36:24 +0000

php-cldn-libpq (12.22-0ubuntu0.20.04.4+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private libpq for the PHP 8.4/8.5 packages of php-repos.clouding.io on Ubuntu
    14.04 (PHP >= 8.4 needs libpq >= 10; trusty has 9.3): Ubuntu focal's
    postgresql-12 12.22-0ubuntu0.20.04.4 (upstream tarball and all Ubuntu patches,
    unchanged), client library only, built against OpenSSL 1.1 and installed under
    /usr/lib/php-cldn/libpq, used only through the RPATH of those PHP packages; the
    system libpq5 is not replaced.
  * Own minimal packaging (libpq only, no server, tools or documentation).

 -- clouding.io <soporte@clouding.io>  Sun, 25 Oct 2026 11:45:00 +0200
```

Our complete `debian/` directory is in [`debian/`](debian/).
