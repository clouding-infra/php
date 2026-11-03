# php-cldn-memcached 1.0.18-4.2+ubuntu14.04.1+cldn1 for Ubuntu 14.04 LTS (Trusty)

Rebuilt by us, published in the `deps` component of trusty. Binary packages: `php-cldn-memcached`, `php-cldn-memcached-dev`.

## What we changed, exactly

```
php-cldn-memcached (1.0.18-4.2+ubuntu14.04.1+cldn1) trusty; urgency=medium

  * Private memcached for the PHP extension packages of php-
    repos.clouding.io on this release: the upstream source and all
    patches of the distribution source package libmemcached_1.0.18-4.2
    (unchanged), installed under /usr/lib/php-cldn/memcached and used
    only through the RPATH of those packages; the system's own memcached
    (if any) is not replaced. Own minimal packaging.

 -- clouding.io <soporte@clouding.io>  Sun, 01 Nov 2026 15:55:02 +0000
```

Our complete `debian/` directory is in [`debian/`](debian/).
