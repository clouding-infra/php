# php-cldn-libpq 12.22-0ubuntu0.20.04.4+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-libpq`, `php-cldn-libpq-dev`.

## What we changed, exactly

```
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
