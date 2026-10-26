# php-cldn-libxml2 2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1 for Ubuntu 12.04 LTS (Precise)

Rebuilt by us, published in the `deps` component of precise. Binary packages: `php-cldn-libxml2`, `php-cldn-libxml2-dev`.

## What we changed, exactly

```
php-cldn-libxml2 (2.9.10+dfsg-5ubuntu0.20.04.10+debian7.1+cldn1) wheezy; urgency=low

  * Build for Debian 7 wheezy (also used for Ubuntu 12.04 precise): the
    same Ubuntu focal sources and packaging as 2.9.10+dfsg-
    5ubuntu0.20.04.10+ubuntu14.04.1+cldn1 (trusty), for the php-
    repos.clouding.io PHP packages that need a newer library than wheezy
    has; private under /usr/lib/php-cldn, used only through their RPATH.

 -- clouding.io build <soporte@clouding.io>  Mon, 26 Oct 2026 02:03:21 +0000

php-cldn-libxml2 (2.9.10+dfsg-5ubuntu0.20.04.10+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private libxml2 for the PHP 8.4/8.5 packages of php-repos.clouding.io on Ubuntu
    14.04 (PHP >= 8.4 needs libxml2 >= 2.9.4; trusty has 2.9.1): Ubuntu focal's
    libxml2 2.9.10+dfsg-5ubuntu0.20.04.10 (upstream tarball and all 33 Ubuntu
    patches, unchanged) installed under /usr/lib/php-cldn/libxml2, used only through
    the RPATH of those PHP packages; the system libxml2 is not replaced.
  * Own minimal packaging (no python bindings, no documentation packages).

 -- clouding.io <soporte@clouding.io>  Sun, 25 Oct 2026 10:00:00 +0200
```

Our complete `debian/` directory is in [`debian/`](debian/).
