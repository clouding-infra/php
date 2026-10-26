# php-cldn-icu 66.1-2ubuntu2.1+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-icu`, `php-cldn-icu-dev`.

## What we changed, exactly

```
php-cldn-icu (66.1-2ubuntu2.1+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private ICU for the PHP 8.5 packages of php-repos.clouding.io on Ubuntu 14.04
    (PHP >= 8.5 needs ICU >= 57.1; trusty has 52): Ubuntu focal's icu
    66.1-2ubuntu2.1 (upstream tarball and all 13 Ubuntu patches, unchanged),
    libraries only, installed under /usr/lib/php-cldn/icu and used only through the
    RPATH of those PHP packages; the system libicu52 is not replaced.
  * Own minimal packaging (libraries only, no tools or documentation).

 -- clouding.io <soporte@clouding.io>  Sun, 25 Oct 2026 16:10:00 +0200
```

Our complete `debian/` directory is in [`debian/`](debian/).
