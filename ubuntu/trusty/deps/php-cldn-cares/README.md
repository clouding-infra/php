# php-cldn-cares 1.18.1-3+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-cares`, `php-cldn-cares-dev`.

## What we changed, exactly

```
php-cldn-cares (1.18.1-3+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private cares for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package c-ares_1.18.1-3
    (unchanged), installed under /usr/lib/php-cldn/cares and used only
    through the RPATH of those packages; the system's own cares (if any)
    is not replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Sat, 31 Oct 2026 14:39:18 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).
